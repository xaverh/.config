(use-modules (gnu)
             (guix build-system trivial)
             (guix build-system gnu)
             (guix build-system copy)
             (guix build-system linux-module)
             (guix build-system font)
             (guix build-system emacs)
             (guix build-system meson)
             (guix download)
             (guix git-download)
             (guix licenses)
             (guix packages)
             (guix gexp)
             (guix utils)
             (gnu packages linux)
             (gnu packages base)
             (gnu packages compression)
             (gnu packages parallel)
             (gnu packages admin)
             (gnu packages emacs-xyz)
             (gnu packages freedesktop)
             (gnu packages fontutils)
             (gnu packages lua)
             (gnu packages pkg-config)
             (gnu packages xdisorg)
             (gnu packages xorg)
             (gnu system linux-initrd)
             (gnu system privilege)
             (guix modules)
             (guix transformations)          ; for options->transformation / --tune
             (srfi srfi-1)
             (ice-9 match)
             (ice-9 binary-ports)
             (guix build utils))

(use-service-modules cups dbus desktop networking ssh sound xorg)

;; Set this to the hostname of the machine you are configuring.
;; "azealia" = 2013 Mac Pro (broadcom-sta, XFS root, swap)
;; "aaliyah" = Dell Latitude 5320 (Btrfs root, no swap)
(define this-hostname "aaliyah")


(define linux
  ;; Inlined from the former single-use corrupt-linux.
  ;; TODO: This very directly depends on guix internals.
  ;; letrec* so extract-sources can call itself.
  (letrec* ((freedo linux-libre)
         (name "linux")
         (configs "")
         (defconfig "nonguix_defconfig")
         (modconfig #f)
         (gexp-inputs (@@ (guix gexp) gexp-inputs))
         (linux-srcarch (@@ (gnu packages linux) linux-srcarch))
         (extract-gexp-inputs (compose gexp-inputs force origin-uri))
         (origin->input-things
          (lambda (origin)
            (map gexp-input-thing (extract-gexp-inputs origin))))
         (extract-sources
          (lambda (inputs)
            (fold (λ (input sources)
                    (if (origin? input)
                        (if (string? (origin-uri input))
                            (acons (origin-uri input) (origin-hash input) sources)
                            (append sources
                                    (extract-sources (origin->input-things input))))
                        sources))
                  '()
                  inputs)))
         (version (package-version freedo))
         (url (string-append "mirror://kernel.org/linux/kernel/v" (version-major version) ".x/linux-" version ".tar.xz"))
         (pristine-source (package-source freedo))
         (inputs (map gexp-input-thing (extract-gexp-inputs pristine-source)))
         (sources (extract-sources inputs))
         (hash (or (assoc-ref sources url)
                   (error "fail to find hash for" freedo)))
         (patches
          (delete (@@ (gnu packages linux) %boot-logo-patch)
                  (origin-patches pristine-source))))
    (package
      (inherit
       (customize-linux
        #:name name
        #:linux
        (package
          (inherit freedo)
          (version version)
          (arguments
           (substitute-keyword-arguments (package-arguments freedo)
             ((#:phases phases '%standard-phases)
              #~(modify-phases #$phases
                  (add-before 'configure 'nonguix-configure
                    (lambda args
                      (let ((defconfig
                             (format #f "arch/~a/configs/nonguix_defconfig"
                                     #$(linux-srcarch))))
                        (apply (assoc-ref #$phases 'configure) args)
                        (modify-defconfig
                         ".config" '(
                                     ;; Driver for MT7612U-based wireless USB 3.0 dongles.
                                     "CONFIG_MT76x2U=m"
                                     ;; Enable support for CIK (Sea Islands) asics
                                     "CONFIG_DRM_AMDGPU_CIK=y"
                                     "CONFIG_DRM_AMDGPU_SI=y"
                                     ;; Driver for MediaTek mt7921e wireless chipset
                                     "CONFIG_MT7921E=m"
                                     ;; Activate driver module for RT1318/RT713 (Lunar Lake)
                                     "CONFIG_SND_SOC_INTEL_USER_FRIENDLY_LONG_NAMES=y"
                                     "CONFIG_SND_SOC_INTEL_SOUNDWIRE_SOF_MACH=m"))
                        (invoke "make" "savedefconfig")
                        (rename-file "defconfig" defconfig)))))))))
        #:source (origin
                   (method url-fetch)
                   (uri url)
                   (hash hash)
                   (patches patches))
        #:configs configs
        #:defconfig defconfig
        #:modconfig modconfig))
      (home-page "https://www.kernel.org/")
      (synopsis "Linux kernel with nonfree binary blobs included")
      (description
       "The unmodified Linux kernel, including nonfree blobs, for running Guix System
on hardware which requires nonfree software to function."))))

;; --- Firmware ---

(define linux-firmware
  (package
    (name "linux-firmware")
    (version "20261019")
    (source (origin
              (method url-fetch)
              (uri (string-append "mirror://kernel.org/linux/kernel/firmware/linux-firmware-" version ".tar.xz"))
              (sha256
               (base32
                "1jnl1kblhpkrvc0dz9nzplk6qsciwq9z6z4c5sllpizjpasil3d1"))))
    (build-system gnu-build-system)
    (arguments
     (list #:tests? #f
           #:strip-binaries? #f
           #:validate-runpath? #f
           #:make-flags #~(list (string-append "DESTDIR=" #$output))
           #:phases
           #~(modify-phases %standard-phases
               (add-after 'unpack 'patch-out-check_whence.py
                 (lambda _
                   (substitute* "copy-firmware.sh"
                     (("./check_whence.py")
                      "true"))))
               (delete 'configure)
               (replace 'install
                 (lambda* (#:key (parallel-build? #t) (make-flags '())
                           #:allow-other-keys)
                   (let ((num-jobs (if parallel-build?
                                       (number->string (parallel-job-count))
                                       "1")))
                     (setenv "ZSTD_CLEVEL" "19")
                     (setenv "ZSTD_NBTHREADS" num-jobs)
                     (apply invoke "make" "install-zst" "-j" num-jobs
                            make-flags)))))))
    (native-inputs (list parallel rdfind zstd))
    (home-page
     "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git")
    (synopsis "Nonfree firmware blobs for Linux")
    (description "Nonfree firmware blobs for enabling support for various
hardware in the Linux kernel.")
    (license
     (license "nonfree" "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/plain/WHENCE" #f))))

(define (select-firmware keep)
  "Modify linux-firmware copy list to retain only files matching KEEP regex."
  #~(lambda _
      (use-modules (ice-9 regex))
      (substitute* "WHENCE"
        (("^(File|RawFile): *([^ ]*)(.*)" _ type file rest)
         (string-append (if (string-match #$keep file) type "Skip") ": " file rest))
        (("^Link: *(.*) *-> *(.*)" _ file target)
         (string-append (if (string-match #$keep target) "Link" "Skip")
                        ": " file " -> " target)))))

(define intel-microcode
  (package
    (name "intel-microcode")
    (version "20250512")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files.git")
             (commit (string-append "microcode-" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0da4aj0hpj6xn9vfb0k7mznndv53ihbv3mhjz71skwmy1vbibay5"))))
    (build-system copy-build-system)
    (arguments
     (list #:install-plan
           #~(let ((doc (string-append "share/doc/" #$name "-" #$version "/")))
               `(("intel-ucode" "lib/firmware/")
                 ("README.md" ,doc)
                 ("releasenote.md" ,doc)
                 ("security.md" ,doc)))))
    (home-page
     "https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files")
    (synopsis "Processor microcode firmware for Intel CPUs")
    (description "Updated system processor microcode for Intel processors.")
    (license (license "nonfree" "file://license" #f))))

(define amd-microcode
  (package
    (inherit linux-firmware)
    (name "amd-microcode")
    (arguments
     (cons* #:license-file-regexp "LICENSE.amd-ucode"
            (substitute-keyword-arguments (package-arguments linux-firmware)
              ((#:phases phases #~%standard-phases)
               #~(modify-phases #$phases
                   (add-after 'unpack 'select-firmware
                     #$(select-firmware "^amd-ucode/")))))))
    (synopsis "Processor microcode firmware for AMD CPUs")
    (description "Updated system processor microcode for AMD x86-64 processors.")
    (license
     (license "nonfree" "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/plain/LICENSE.amd-ucode" #f))))

;; --- broadcom-sta (wl) proprietary kernel module for BCM4360 etc. ---
(define broadcom-sta
  (package
    (name "broadcom-sta")
    (version "6.30.223.271")
    (source (origin
              (method url-fetch/tarbomb)
              (uri "https://docs.broadcom.com/docs-and-downloads/docs/linux_sta/hybrid-v35_64-nodebug-pcoem-6_30_223_271.tar.gz")
              (sha256
               (base32 "1gj485qqr190idilacpxwgqyw21il03zph2rddizgj7fbd6pfyaz"))))
    (build-system linux-module-build-system)
    (arguments
     (list #:linux linux
           #:tests? #f
           #:phases
           #~(modify-phases %standard-phases
               (add-after 'unpack 'apply-patches
                 (lambda* (#:key inputs #:allow-other-keys)
                   ;; Patches from joanbm/broadcom-wl-linux-mainline (used by Gentoo for 7.3)
                   (let* ((tarball (assoc-ref inputs "wl-patches"))
                          (dest (string-append (getcwd) "/wl-patches")))
                     (mkdir-p dest)
                     (invoke "tar" "xf" tarball "-C" dest)
                     (let ((patches (sort (find-files dest "[.]patch$") string<?)))
                       (for-each
                        (lambda (p)
                          (system* "patch" "-p1" "--forward" "--input" p))
                        patches))))))))
    (native-inputs
     (list (origin
             (method url-fetch)
             (uri "https://github.com/joanbm/broadcom-wl-linux-mainline/archive/337e6e38b1a60ad783206dc09762f9981421ba73.tar.gz")
             (sha256
              (base32 "041gh3wrqbpg0c0qa0mi9kcsxh1m6aa1g15gq0wpc0s6fm01465w"))
             (file-name "wl-patches"))))
    (home-page "https://www.broadcom.com/support/802.11")
    (synopsis "Broadcom 802.11 Linux STA wireless driver (wl)")
    (description "Proprietary hybrid Linux driver for Broadcom BCM43xx chips,
including the BCM4360 found in the 2013 Mac Pro.  This is the usual working
solution when the in-tree b43/brcmfmac drivers do not support the hardware.
Patches are from joanbm/broadcom-wl-linux-mainline (the set Gentoo uses for
kernel 7.3).")
    (license (license "nonfree" "https://www.broadcom.com/support/802.11" #f))
    (supported-systems '("x86_64-linux"))))



;; --- Microcode initrd (self-contained, no nonguix modules) ---


;; Only import Guix/GNU modules; exclude the one that pulls in (gcrypt hash)
(define (import-microcode-module? module)
  "Return true if MODULE is a Guix or GNU module that is safe for the initrd.
   Excludes (guix store deduplication) and everything else (ice-9, srfi, ...)."
  (and (or (eq? (car module) 'guix)
           (eq? (car module) 'gnu))
       (not (equal? module '(guix store deduplication)))))

(define (concatenate-files-gexp)
  #~(define (concatenate-files files result)
      "Make RESULT the concatenation of all of FILES (binary-safe)."
      (call-with-output-file result
        (lambda (out)
          (for-each
           (lambda (file)
             (call-with-input-file file
               (lambda (in)
                 (let loop ()
                   (let ((bv (get-bytevector-some in)))
                     (unless (eof-object? bv)
                       (put-bytevector out bv)
                       (loop)))))
               #:binary #t))
           files))
        #:binary #t)))

(define* (microcode-initrd file-systems
                           #:key
                           (initrd base-initrd)
                           (microcode-packages (list amd-microcode
                                                     intel-microcode))
                           #:allow-other-keys
                           #:rest rest)
  "Build INITRD, extended to include x86 processor microcode from
MICROCODE-PACKAGES."
  (let ((args (strip-keyword-arguments '(#:initrd #:microcode-packages) rest)))
    (combined-initrd (microcode-initrd* microcode-packages)
                     (apply initrd file-systems
                            args))))

(define (microcode-initrd* microcode-packages)
  "Build an uncompressed initrd containing x86 processor microcode."
  (define builder
    (with-imported-modules (source-module-closure
                            '((gnu build linux-initrd)
                              (guix build utils))
                            #:select? import-microcode-module?)
      #~(begin
          (use-modules (gnu build linux-initrd)
                       (guix build utils)
                       (ice-9 binary-ports))
          #$(concatenate-files-gexp)
          (let* ((initrd (string-append #$output "/initrd.cpio"))
                 (dest-dir "kernel/x86/microcode")
                 (amd-bin   (string-append dest-dir "/AuthenticAMD.bin"))
                 (intel-bin (string-append dest-dir "/GenuineIntel.bin")))
            (mkdir-p dest-dir)
            (for-each
             (lambda (package)
               (let ((intel-ucode (string-append package
                                                 "/lib/firmware/intel-ucode"))
                     (amd-ucode (string-append package
                                               "/lib/firmware/amd-ucode")))
                 (when (directory-exists? intel-ucode)
                   (concatenate-files (find-files intel-ucode ".*")
                                      intel-bin))
                 (when (directory-exists? amd-ucode)
                   (concatenate-files (find-files amd-ucode
                                                  "^microcode_amd.*\\.bin$")
                                      amd-bin))))
             '#$microcode-packages)
            (mkdir-p #$output)
            (write-cpio-archive initrd "kernel" #:compress? #f)))))
  (file-append (computed-file "microcode-initrd" builder)
               "/initrd.cpio"))

(define (combined-initrd . initrds)
  "Return a combined initrd by concatenating INITRDS."
  (define builder
    (with-imported-modules (source-module-closure
                            '((guix build utils))
                            #:select? import-microcode-module?)
      #~(begin
          (use-modules (guix build utils)
                       (ice-9 binary-ports))
          #$(concatenate-files-gexp)
          (let ((initrd (string-append #$output "/initrd.img"))
                (references
                 (let loop ((lst '#$initrds) (acc '()))
                   (if (null? lst)
                       (reverse acc)
                       (let* ((initrd (car lst))
                              (ref (string-append (dirname initrd) "/references")))
                         (loop (cdr lst)
                               (if (file-exists? ref)
                                   (cons ref acc)
                                   acc))))))
                (new-references
                 (string-append #$output "/references")))
            (mkdir-p #$output)
            (concatenate-files '#$initrds initrd)
            (when (not (null? references))
              (concatenate-files references new-references))))))
  (file-append (computed-file "combined-initrd" builder)
               "/initrd.img"))

;; --- Original user packages: patchelf and firefox-bin ---

(define patchelf-0.19
  (let* ((gcc     (@@ (gnu packages gcc) gcc))
         (binutils (@@ (gnu packages base) binutils))
         (glibc   (@@ (gnu packages base) glibc)))
    (package
      (name "patchelf")
      (version "0.19.0")
      (source
       (origin
         (method url-fetch)
         (uri (string-append "https://github.com/NixOS/patchelf/releases/download/"
                             version "/patchelf-" version ".tar.bz2"))
         (sha256
          (base32 "1x987whhmhh71bpyd2i2r5pgjfkd2cgklzcybf4mf1vkaznd72di"))))
      (build-system gnu-build-system)
      (arguments
       (list #:tests? #f))
      (inputs
       (list (list gcc "lib") glibc))
      (native-inputs
       (list gcc binutils))
      (synopsis "Modify ELF interpreter and RPATH (0.19)")
      (description "PatchELF 0.19, required for --no-clobber-old-sections.")
      (home-page "https://github.com/NixOS/patchelf")
      (license gpl3+)
      (supported-systems '("x86_64-linux")))))

(define firefox-bin
  (let* ((glibc         (@@ (gnu packages base) glibc))
         (gtk+          (@@ (gnu packages gtk) gtk+))
         (gtk+-2        (@@ (gnu packages gtk) gtk+-2))
         (glib          (@@ (gnu packages glib) glib))
	 (at-spi2-core  (@@ (gnu packages gtk) at-spi2-core))
         (pango         (@@ (gnu packages gtk) pango))
         (cairo         (@@ (gnu packages gtk) cairo))
         (freetype      (@@ (gnu packages fontutils) freetype))
         (fontconfig    (@@ (gnu packages fontutils) fontconfig))
         (dbus          (@@ (gnu packages glib) dbus))
         (pulseaudio    (@@ (gnu packages pulseaudio) pulseaudio))
         (alsa-lib      (@@ (gnu packages linux) alsa-lib))
         (mesa          (@@ (gnu packages gl) mesa))
         (libx11        (@@ (gnu packages xorg) libx11))
         (libxtst       (@@ (gnu packages xorg) libxtst))
	 (libxcb        (@@ (gnu packages xorg) libxcb))
         (libxcomposite (@@ (gnu packages xorg) libxcomposite))
         (libxdamage    (@@ (gnu packages xorg) libxdamage))
	 (libxcursor    (@@ (gnu packages xorg) libxcursor))
         (libxext       (@@ (gnu packages xorg) libxext))
	 (libxi         (@@ (gnu packages xorg) libxi))
         (libxfixes     (@@ (gnu packages xorg) libxfixes))
	 (libxrandr     (@@ (gnu packages xorg) libxrandr))
         (libxrender    (@@ (gnu packages xorg) libxrender))
         (gcc           (@@ (gnu packages gcc) gcc))
         (tar           (@@ (gnu packages base) tar))
         (xz            (@@ (gnu packages compression) xz))
         (patchelf      patchelf-0.19)
         (coreutils     (@@ (gnu packages base) coreutils))
         (gdk-pixbuf    (@@ (gnu packages gtk) gdk-pixbuf))
         (librsvg       (@@ (gnu packages gnome) librsvg))
         (adwaita-icon-theme (@@ (gnu packages gnome) adwaita-icon-theme))
         (desktop-file-utils (@@ (gnu packages freedesktop) desktop-file-utils))
         (gsettings-desktop-schemas (@@ (gnu packages gnome) gsettings-desktop-schemas))
         (ffmpeg         (@@ (gnu packages video) ffmpeg))
         (speech-dispatcher (@@ (gnu packages speech) speech-dispatcher))
         (libva          (@@ (gnu packages video) libva))
         (libpciaccess   (@@ (gnu packages xorg) libpciaccess)))
    (package
      (name "firefox-bin")
      (version "162.0.2")
      (source
       (origin
         (method url-fetch)
         (uri (string-append "https://ftp.mozilla.org/pub/firefox/releases/"
                             version "/linux-x86_64/en-US/firefox-"
                             version ".tar.xz"))
         (sha256
          (base32 "0cba20apm73bj6v4hrawp4lql3wrq4gnkz1bg0bkv2ryf4x02j9x"))))
      (build-system trivial-build-system)
      (arguments
       (list
        #:modules '((guix build utils))
        #:builder
        #~(begin
            (use-modules (guix build utils)
                         (ice-9 ftw)
                         (ice-9 popen)
                         (ice-9 rdelim)
                         (ice-9 regex)
                         (srfi srfi-1))
            (let* ((out          #$output)
                   (source       #$(package-source this-package))
                   (tar-bin      (string-append #$tar "/bin/tar"))
                   (patchelf-bin (string-append #$patchelf "/bin/patchelf"))
                   (interpreter  (string-append #$glibc "/lib/ld-linux-x86-64.so.2"))
                   (gcc-lib      #$(gexp-input gcc "lib"))
                   (lib-dirs     (list (string-append #$glibc "/lib")
                                        (string-append gcc-lib "/lib")
                                        (string-append #$glib "/lib")
                                        (string-append #$gtk+ "/lib")
                                        (string-append #$gtk+-2 "/lib")
                                        (string-append #$at-spi2-core "/lib")
                                        (string-append #$gdk-pixbuf "/lib")
                                        (string-append #$librsvg "/lib")
                                        (string-append #$pango "/lib")
                                        (string-append #$cairo "/lib")
                                        (string-append #$freetype "/lib")
                                        (string-append #$fontconfig "/lib")
                                        (string-append #$dbus "/lib")
                                        (string-append #$pulseaudio "/lib")
                                        (string-append #$alsa-lib "/lib")
                                        (string-append #$mesa "/lib")
                                        (string-append #$libx11 "/lib")
                                        (string-append #$libxcb "/lib")
                                        (string-append #$libxi "/lib")
                                        (string-append #$libxtst "/lib")
                                        (string-append #$libxcomposite "/lib")
                                        (string-append #$libxdamage "/lib")
                                        (string-append #$libxcursor "/lib")
                                        (string-append #$libxext "/lib")
                                        (string-append #$libxfixes "/lib")
                                        (string-append #$libxrandr "/lib")
                                        (string-append #$libxrender "/lib")
                                        (string-append #$ffmpeg "/lib")
                                        (string-append #$speech-dispatcher "/lib")
                                        (string-append #$libva "/lib")
                                        (string-append #$libpciaccess "/lib")))
                   ;; $ORIGIN/ffmpeg is first on purpose.  dlopen gives up
                   ;; when a candidate exists but open() returns EACCES, which
                   ;; is how the RDD/utility broker rejects /gnu/store.
                   (rpath        (string-append "$ORIGIN/ffmpeg:$ORIGIN:"
                                                (string-join lib-dirs ":")))
                   (vendor-rpath (string-append "$ORIGIN:"
                                                (string-join lib-dirs ":"))))
              (unsetenv "LD_LIBRARY_PATH")
              (unsetenv "LD_PRELOAD")
              (setenv "LC_ALL" "C")
              (setenv "PATH" (string-append #$coreutils "/bin:"
                                            #$tar "/bin:"
                                            #$xz "/bin"))
              (invoke tar-bin "xf" source)
              (chdir "firefox")
              ;; Path of a resolved NEEDED entry, or #f for the loader itself.
              (define (dep-path line file)
                (cond
                 ((string-match "not found" line)
                  (error "unresolved dynamic dependency" file line))
                 ((string-match "=>[ \t]+(/[^ \t]+)" line)
                  => (lambda (m) (match:substring m 1)))
                 (else #f)))

              (define (ldd-lines file)
                ;; A name with no "/" is a library search, not a file.
                ;; ld.so --list firefox -> "cannot open shared object file: firefox".
                (let* ((listed (if (or (string-prefix? "/" file)
                                       (string-prefix? "./" file))
                                   file
                                   (string-append "./" file)))
                       (port (open-pipe* OPEN_READ interpreter "--list" listed))
                       (lines
                        (let loop ((acc '()))
                          (let ((line (read-line port)))
                            (if (eof-object? line)
                                (reverse acc)
                                (loop (cons line acc))))))
                       (status (close-pipe port)))
                  (unless (eqv? 0 (status:exit-val status))
                    (error "ld.so --list failed" listed status lines))
                  lines))

              (define (library-soname file)
                (let* ((port (open-pipe* OPEN_READ patchelf-bin
                                         "--print-soname" file))
                       (line (read-line port))
                       (status (close-pipe port)))
                  (unless (eqv? 0 (status:exit-val status))
                    (error "patchelf --print-soname failed" file line))
                  (if (or (eof-object? line)
                          (string-null? (string-trim-both line)))
                      (basename file)
                      (string-trim-both line))))

              ;; SONAMEs Firefox already loads.  Kept out of $ORIGIN/ffmpeg so
              ;; this directory being first on the rpath does not shadow them.
              (define (needed-basenames files)
                (delete-duplicates
                 (append-map
                  (lambda (file)
                    (filter-map
                     (lambda (line)
                       (let ((path (dep-path line file)))
                         ;; Compare SONAMEs, not the on-disk filename.
                         ;; ldd may print libfoo.so.1.2.3 while DT_SONAME
                         ;; is libfoo.so.1.
                         (and path (library-soname path))))
                     (ldd-lines file)))
                  (filter file-exists? files))))

              ;; Non-glibc store objects reachable from SEEDS.  Canonicalized
              ;; so a SONAME symlink and its target are not vendored twice.
              (define (collect-deps seeds)
                (define (codec-dep? path)
                  (and (string? path)
                       (string-prefix? "/gnu/store/" path)
                       (not (string-prefix? (string-append #$glibc "/") path))
                       (file-exists? path)))
                (let loop ((queue (map canonicalize-path seeds))
                           (seen '())
                           (acc '()))
                  (if (null? queue)
                      (reverse acc)
                      (let ((file (car queue)))
                        (if (member file seen)
                            (loop (cdr queue) seen acc)
                            (let* ((deps (filter-map
                                          (lambda (line)
                                            (let ((path (dep-path line file)))
                                              (and (codec-dep? path)
                                                   (canonicalize-path path))))
                                          (ldd-lines file)))
                                   (fresh (filter
                                           (lambda (d)
                                             (not (or (member d seen)
                                                      (member d queue)
                                                      (member d acc))))
                                           deps)))
                              (loop (append (cdr queue) fresh)
                                    (cons file seen)
                                    (cons file acc))))))))

              (define (soname-libs dir)
                (let ((names (scandir dir)))
                  (unless names
                    (error "cannot read ffmpeg library directory" dir))
                  (filter-map
                   (lambda (name)
                     (and (string-match
                           "^lib(avcodec|avutil|avformat|swresample|swscale)\\.so\\.[0-9]+$"
                           name)
                          (string-append dir "/" name)))
                   names)))
              (define executables
                '("firefox" "firefox-bin" "plugin-container" "updater"
                  "crashreporter" "webapprt-stub" "glxtest" "vaapitest"
                  "gfxtest"))               ; added
              (for-each
               (lambda (file)
                 (when (file-exists? file)
                   (invoke patchelf-bin
                           "--no-clobber-old-sections"
                           "--set-interpreter" interpreter
                           file)
                   (invoke patchelf-bin
                           "--no-clobber-old-sections"
                           "--set-rpath" rpath
                           file)))
               executables)
              (for-each
               (lambda (file)
                 (when (and (string-suffix? ".so" file)
                            (file-exists? file))
                   (invoke patchelf-bin
                           "--no-clobber-old-sections"
                           "--set-rpath" rpath
                           file)))
               '("libxul.so" "libmozgtk.so" "liblgpllibs.so"
                 "libmozsandbox.so" "libnspr4.so" "libnss3.so"
                 "libnssutil3.so" "libplc4.so" "libplds4.so"
                 "libsmime3.so" "libssl3.so"))
              (mkdir-p (string-append out "/lib"))
              (mkdir-p (string-append out "/bin"))
              (copy-recursively "." (string-append out "/lib/firefox"))
              ;; H.264/AAC (YouTube live, and AAC beside VP9/AV1 video) are not in
              ;; bundled ffvpx.  Firefox dlopens libavcodec inside the RDD and
              ;; utility sandboxes, which can read the install directory but
              ;; not /gnu/store, so an rpath into the store is denied.
              (let* ((ffdir (string-append out "/lib/firefox/ffmpeg"))
                     (needed (needed-basenames
                              '("firefox" "firefox-bin" "plugin-container"
                                "libxul.so" "libmozgtk.so" "liblgpllibs.so"
                                "libmozsandbox.so")))
                     (seeds (soname-libs (string-append #$ffmpeg "/lib"))))
                (when (null? seeds)
                  (error "ffmpeg has no versioned libavcodec SONAME"))
                (mkdir-p ffdir)
                (let ((copied
                       (fold
                        (lambda (src n)
                          (let* ((soname (library-soname src))
                                 (dest (string-append ffdir "/" soname)))
                            (if (member soname needed)
                                n
                                (begin
                                  (when (file-exists? dest)
                                    (error "codec library name collision"
                                           dest src))
                                  (copy-file src dest)
                                  (chmod dest #o644)
                                  (invoke patchelf-bin
                                          "--set-rpath" vendor-rpath dest)
                                  (+ n 1)))))
                        0
                        (collect-deps seeds))))
                  (when (zero? copied)
                    (error "no ffmpeg codec libraries to vendor"))
                  (format #t "vendored ~a ffmpeg libraries into ~a~%"
                          copied ffdir)))
              (symlink (string-append out "/lib/firefox/firefox")
                       (string-append out "/bin/firefox"))
              (mkdir-p (string-append out "/share/applications"))
              (call-with-output-file
                  (string-append out "/share/applications/firefox.desktop")
                (lambda (port)
                  (format port "\
[Desktop Entry]
Name=Firefox
Exec=~a/bin/firefox %u
Icon=firefox
Type=Application
Categories=Network;WebBrowser;
MimeType=text/html;text/xml;application/xhtml+xml;
StartupNotify=true
Terminal=false
" out)))))))
      (inputs
       (list glibc
             (list gcc "lib") glib
             gtk+ gtk+-2 pango cairo freetype fontconfig at-spi2-core
             dbus pulseaudio alsa-lib mesa libx11 libxcb libxi libxtst libxcomposite libxdamage
             libxcursor libxext libxfixes libxrandr libxrender
             ffmpeg speech-dispatcher libva libpciaccess))
      (propagated-inputs
       (list gdk-pixbuf
             librsvg
             adwaita-icon-theme
             dbus                      ; provides dbus-launch
             desktop-file-utils        ; provides update-desktop-database
             gsettings-desktop-schemas ; GSettings schemas
             gtk+))
      (native-inputs
       (list tar xz patchelf coreutils))
      (supported-systems '("x86_64-linux"))
      (home-page "https://www.mozilla.org/firefox/")
      (synopsis "Mozilla Firefox (official binary)")
      (description
       "Official Mozilla Firefox binary, patched with patchelf 0.19.  H.264,
AAC and the other codecs the official build does not ship come from Guix's
ffmpeg, copied next to libxul so the sandboxed decoders can open them.  The
RDD and utility sandboxes allow the install directory, but not /gnu/store,
so an rpath pointing at the store is not enough.")
      (license mpl2.0))))

;; NEO Emacs 0.0.23, official x86_64 Linux release.
;; A from-source build needs Rust 1.100.1 plus the Elisp bootstrap, so this
;; follows firefox-bin: unpack the upstream tarball and point its interpreter
;; and RUNPATH at Guix libraries.  The tree is relocatable (bin/ next to
;; share/neomacs and libexec/neomacs), which is what the binary's runtime-root
;; walk looks for.  GUI libraries are dlopen'd, not DT_NEEDED, so they go on
;; the same RUNPATH.  The wrapper only supplies search paths Guix does not
;; bake into those libraries (GStreamer plugins, Vulkan ICDs, EGL vendors).
(define neomacs
  (let* ((glibc            (@@ (gnu packages base) glibc))
         (gcc              (@@ (gnu packages gcc) gcc))
         (ncurses-tinfo    (@@ (gnu packages ncurses) ncurses/tinfo))
         (gstreamer        (@@ (gnu packages gstreamer) gstreamer))
         (gst-plugins-base (@@ (gnu packages gstreamer) gst-plugins-base))
         (gst-plugins-good (@@ (gnu packages gstreamer) gst-plugins-good))
         (gst-libav        (@@ (gnu packages gstreamer) gst-libav))
         (glib             (@@ (gnu packages glib) glib))
         (dbus             (@@ (gnu packages glib) dbus))
         (zlib             (@@ (gnu packages compression) zlib))
         (gzip             (@@ (gnu packages compression) gzip))
         (fontconfig       (@@ (gnu packages fontutils) fontconfig))
         (libx11           (@@ (gnu packages xorg) libx11))
         (libxfixes        (@@ (gnu packages xorg) libxfixes))
         (libxi            (@@ (gnu packages xorg) libxi))
         (libxrender       (@@ (gnu packages xorg) libxrender))
         (libxcb           (@@ (gnu packages xorg) libxcb))
         (libxkbcommon     (@@ (gnu packages xdisorg) libxkbcommon))
         (wayland          (@@ (gnu packages freedesktop) wayland))
         (mesa             (@@ (gnu packages gl) mesa))
         (libglvnd         (@@ (gnu packages gl) libglvnd))
         (vulkan-loader    (@@ (gnu packages vulkan) vulkan-loader))
         (lcms             (@@ (gnu packages ghostscript) lcms))
         (wpewebkit        (@@ (gnu packages webkit) wpewebkit))
         (tar              (@@ (gnu packages base) tar))
         (coreutils        (@@ (gnu packages base) coreutils))
         (bash             (@@ (gnu packages bash) bash-minimal))
         (patchelf         patchelf-0.19))
    (package
      (name "neomacs")
      (version "0.0.23")
      (source
       (origin
         (method url-fetch)
         (uri (string-append
               "https://github.com/eval-exec/neomacs/releases/download/v"
               version
               "/neomacs-" version "-x86_64-unknown-linux-gnu.tar.gz"))
         (sha256
          (base32 "08k9d2ss6r167nbq5z7qx77n3h2pjq6ycyrn0ic9g0iiplhpa295"))))
      (build-system trivial-build-system)
      (arguments
       (list
        #:modules '((guix build utils)
                    (srfi srfi-1)
                    (srfi srfi-13))
        #:builder
        #~(begin
            (use-modules (guix build utils)
                         (srfi srfi-1)
                         (srfi srfi-13))
            (let* ((out         #$output)
                   (version     #$(package-version this-package))
                   (source      #$(package-source this-package))
                   (patchelf-bin (string-append #$patchelf "/bin/patchelf"))
                   (interpreter (string-append #$glibc "/lib/ld-linux-x86-64.so.2"))
                   (gcc-lib     #$(gexp-input gcc "lib"))
                   (lib-dirs
                    (map (lambda (pkg)
                           (string-append pkg "/lib"))
                         (list #$glibc gcc-lib #$ncurses-tinfo
                               #$gstreamer #$gst-plugins-base
                               #$glib #$zlib #$fontconfig #$dbus
                               #$libx11 #$libxfixes #$libxi #$libxrender #$libxcb
                               #$libxkbcommon #$wayland
                               #$mesa #$libglvnd #$vulkan-loader
                               #$lcms #$wpewebkit)))
                   (rpath (string-join lib-dirs ":"))
                   (triple-dir (string-append
                                out "/libexec/neomacs/" version
                                "/x86_64-unknown-linux-gnu/"))
                   (executables
                    (append
                     (list (string-append out "/bin/neomacs")
                           (string-append out "/bin/neomacsclient"))
                     (map (lambda (name)
                            (string-append triple-dir name))
                          '("neomacs-temacs" "bootstrap-neomacs")))))
              (define (require-soname pkg soname)
                (let ((path (string-append pkg "/lib/" soname)))
                  (unless (file-exists? path)
                    (error "neomacs input is missing a shared library" path))))
              (setenv "PATH" (string-append #$coreutils "/bin:"
                                            #$tar "/bin:"
                                            #$gzip "/bin:"
                                            #$bash "/bin:"
                                            #$patchelf "/bin"))
              (mkdir-p out)
              (invoke (string-append #$tar "/bin/tar") "xf" source
                      "-C" out "--strip-components=1")
              (let ((doc (string-append out "/share/doc/neomacs-" version)))
                (mkdir-p doc)
                (for-each
                 (lambda (file)
                   (let ((src (string-append out "/" file)))
                     (when (file-exists? src)
                       (rename-file src (string-append doc "/" file)))))
                 '("README.md" "COPYING" "VERSION")))
              (for-each
               (lambda (entry)
                 (require-soname (car entry) (cadr entry)))
               `((,#$glibc "libc.so.6")
                 (,gcc-lib "libstdc++.so.6")
                 (,gcc-lib "libgcc_s.so.1")
                 (,#$ncurses-tinfo "libtinfo.so.6")
                 (,#$gstreamer "libgstreamer-1.0.so.0")
                 (,#$gstreamer "libgstbase-1.0.so.0")
                 (,#$gst-plugins-base "libgstpbutils-1.0.so.0")
                 (,#$gst-plugins-base "libgstvideo-1.0.so.0")
                 (,#$gst-plugins-base "libgstapp-1.0.so.0")
                 (,#$gst-plugins-base "libgstallocators-1.0.so.0")
                 (,#$glib "libglib-2.0.so.0")
                 (,#$glib "libgobject-2.0.so.0")
                 (,#$glib "libgio-2.0.so.0")
                 (,#$zlib "libz.so.1")
                 (,#$fontconfig "libfontconfig.so.1")
                 (,#$dbus "libdbus-1.so.3")
                 (,#$libx11 "libX11.so.6")
                 (,#$libx11 "libX11-xcb.so.1")
                 (,#$libxfixes "libXfixes.so.3")
                 (,#$libxi "libXi.so.6")
                 (,#$libxrender "libXrender.so.1")
                 (,#$libxcb "libxcb.so.1")
                 (,#$libxkbcommon "libxkbcommon.so.0")
                 (,#$libxkbcommon "libxkbcommon-x11.so.0")
                 (,#$wayland "libwayland-client.so.0")
                 (,#$vulkan-loader "libvulkan.so.1")
                 (,#$lcms "liblcms2.so.2")
                 (,#$wpewebkit "libWPEWebKit-2.0.so.1")))
              ;; Mesa used to ship libEGL itself; newer Guix puts it in libglvnd.
              (unless (or (file-exists? (string-append #$mesa "/lib/libEGL.so.1"))
                          (file-exists? (string-append #$libglvnd "/lib/libEGL.so.1")))
                (error "neomacs input is missing libEGL.so.1"))
              ;; libwayland-egl moved between wayland and mesa; either is fine.
              (unless (or (file-exists? (string-append #$wayland "/lib/libwayland-egl.so.1"))
                          (file-exists? (string-append #$mesa "/lib/libwayland-egl.so.1")))
                (error "neomacs input is missing libwayland-egl.so.1"))
              (for-each
               (lambda (file)
                 (invoke patchelf-bin
                         "--no-clobber-old-sections"
                         "--set-interpreter" interpreter
                         file)
                 (invoke patchelf-bin
                         "--no-clobber-old-sections"
                         "--set-rpath" rpath
                         file)
                 (chmod file #o755))
               executables)
              (substitute* (string-append out "/share/applications/neomacs.desktop")
                (("^Exec=.*")
                 (string-append "Exec=" out "/bin/neomacs %F")))
              (let* ((plugin-dirs
                      (filter directory-exists?
                              (list (string-append #$gstreamer "/lib/gstreamer-1.0")
                                    (string-append #$gst-plugins-base "/lib/gstreamer-1.0")
                                    (string-append #$gst-plugins-good "/lib/gstreamer-1.0")
                                    (string-append #$gst-libav "/lib/gstreamer-1.0"))))
                     (icd-dir (string-append #$mesa "/share/vulkan/icd.d"))
                     (icds (if (directory-exists? icd-dir)
                               (find-files icd-dir "\\.json$")
                               '()))
                     (vendor-dir (string-append #$mesa "/share/glvnd/egl_vendor.d"))
                     (dri-dir (string-append #$mesa "/lib/dri"))
                     (wrap-vars
                      (filter
                       values
                       (list
                        (and (not (null? plugin-dirs))
                             `("GST_PLUGIN_SYSTEM_PATH_1_0" ":" prefix ,plugin-dirs))
                        (and (not (null? plugin-dirs))
                             `("GST_PLUGIN_SYSTEM_PATH" ":" prefix ,plugin-dirs))
                        (and (not (null? icds))
                             `("VK_ICD_FILENAMES" ":" = (,(string-join icds ":"))))
                        (and (not (null? icds))
                             `("VK_DRIVER_FILES" ":" = (,(string-join icds ":"))))
                        `("XDG_DATA_DIRS" ":" prefix
                          (,(string-append #$mesa "/share")
                           ,(string-append #$vulkan-loader "/share")))
                        (and (directory-exists? vendor-dir)
                             `("__EGL_VENDOR_LIBRARY_DIRS" ":" prefix (,vendor-dir)))
                        (and (directory-exists? dri-dir)
                             `("LIBGL_DRIVERS_PATH" ":" prefix (,dri-dir)))))))
                (apply wrap-program
                       (string-append out "/bin/neomacs")
                       wrap-vars))))))
      (inputs
       (list glibc
             (list gcc "lib")
             ncurses-tinfo
             gstreamer gst-plugins-base gst-plugins-good gst-libav
             glib dbus zlib fontconfig
             libx11 libxfixes libxi libxrender libxcb libxkbcommon
             wayland mesa libglvnd vulkan-loader lcms wpewebkit))
      (native-inputs
       (list tar gzip patchelf coreutils bash))
      (supported-systems '("x86_64-linux"))
      (home-page "https://github.com/eval-exec/neomacs")
      (synopsis "GPU-accelerated Emacs, official 0.0.23 binary")
      (description
       "NEO Emacs (neomacs) is a Rust reimplementation of Emacs with a GPU
display engine.  This package installs the official v0.0.23
x86_64-unknown-linux-gnu release and retargets it at Guix's glibc, GStreamer,
Mesa, and related libraries with patchelf.  The terminal interface does not
need a GPU (@command{neomacs -nw}); the GUI dlopens EGL or Vulkan.  Inline
WPE webviews use Guix's wpewebkit.")
      (license gpl3+))))


;; redSGI cursor theme extracted from MaXX Interactive Desktop 2.2.0
(define redsgi-cursors
  (package
    (name "redsgi-cursors")
    (version "2.2.0")
    (source (origin
              (method url-fetch)
              (uri (string-append "https://s3.ca-central-1.amazonaws.com/cdn.maxxinteractive.com/maxx-desktop-installer/MaXX-Desktop-v" version "-LINUX-x86_64-tar.gz"))
              (sha256
		(base32 "0mmirg8w2gjy5d65hfsvpfx2f4lsrbrnkxdzhmmx3zzarqw555sq"))))
    (build-system copy-build-system)
    (arguments
     (list
      #:install-plan
      #~'(("redSGI" "share/icons/redSGI"))
      #:phases
      #~(modify-phases %standard-phases
          (replace 'unpack
            (lambda _
              ;; Extract only the redSGI cursor theme from the large tarball
              (invoke "tar" "xf" #$source
                      "--strip-components=3"
                      "MaXX/share/icons/redSGI"))))))
    (native-inputs (list tar gzip))
    (home-page "https://docs.maxxinteractive.com/")
    (synopsis "redSGI cursor theme from MaXX Interactive Desktop")
    (description
     "The redSGI Xcursor theme (classic SGI-style red cursors) extracted from
the MaXX Interactive Desktop 2.2.0 distribution.")
(license (license "nonfree" "https://docs.maxxinteractive.com/books/licensing/page/sgi-special-license-agreement" #f))))


;; IBM Plex fonts (hinted OTF only, no variable fonts) from latest upstream commit.
;; Inherits from Guix's font-ibm-plex and only overrides source + install phase.
(define font-ibm-plex
  (package
    (inherit (@@ (gnu packages fonts) font-ibm-plex))
    (version "0-ba3013d")
    (source (origin
              (method git-fetch)
              (uri (git-reference
                    (url "https://github.com/IBM/plex")
                    (commit "ba3013d72a8419a22c758cc51c44e04ac7ea565b")))
              (file-name (git-file-name "font-ibm-plex" version))
              (sha256
               (base32 "07cw01wg04jnwqlfa8mim7m6krifl0vk0lc2g2dmj2wxlf34xdf2"))))
    (arguments
     (substitute-keyword-arguments
         (package-arguments (@@ (gnu packages fonts) font-ibm-plex))
       ((#:phases phases)
        #~(modify-phases #$phases
            (replace 'install
              (lambda* (#:key outputs #:allow-other-keys)
                (let* ((out (assoc-ref outputs "out"))
                       (font-dir (string-append out "/share/fonts/opentype"))
                       (doc-dir (string-append out "/share/doc/font-ibm-plex-"
                                               #$version)))
                  (mkdir-p font-dir)
                  (mkdir-p doc-dir)
                  (for-each
                   (lambda (font)
                     (install-file font font-dir))
                   (find-files "." "\\.otf$"
                               (lambda (file stat)
                                 (and (not (string-contains file "variable"))
                                      (or (string-contains file "/hinted/")
                                          (not (string-contains file "/unhinted/")))))))
                  (install-file "LICENSE.txt" doc-dir))))))))))

;; UW ttyp0 2.1 as OpenType Bitmap (.otb) only.
;; U+0027 apostrophe stays at the upstream default, which is the curly
;; glyph (VARIANTS.dat: PApostropheStraight is the straight alternative).
;; Digit zero is switched from the plain form to Digit0Slashed.
(define font-uw-ttyp0
  (package
    (name "font-uw-ttyp0")
    (version "2.1")
    (source (origin
              (method url-fetch)
              (uri (string-append
                    "https://people.mpi-inf.mpg.de/~uwe/misc/uw-ttyp0/uw-ttyp0-"
                    version ".tar.gz"))
              (sha256
               (base32
                "0c0np8m9gnjv4swzs09mijgrivzfalg6q7l1smf5s6jfg7c6sl4r"))))
    (build-system gnu-build-system)
    ;; perl runs bdfmangle.  fonttosfnt wraps the BDF in an OTB sfnt.
    ;; Leave faketime off PATH; configure would wrap fonttosfnt with it.
    (native-inputs
     (list (@@ (gnu packages perl) perl)
           (@@ (gnu packages xorg) fonttosfnt)))
    (arguments
     (list
      #:tests? #f                       ; no test suite
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'select-otb-variants
            (lambda _
              ;; PCF is the only format enabled upstream that we do not
              ;; want.  BDF and the console targets are already off.
              (substitute* "TARGETS.dat"
                (("^GEN_PCF = 1") "GEN_PCF = 0"))
              (substitute* "VARIANTS.dat"
                (("^#COPYTO Digit0Slashed Digit0")
                 "COPYTO Digit0Slashed Digit0"))))
          ;; Not an Autoconf script: it rejects --build/--host and the
          ;; other flags gnu-build-system would pass.
          (replace 'configure
            (lambda* (#:key outputs #:allow-other-keys)
              (let ((out (assoc-ref outputs "out")))
                (invoke "./configure"
                        (string-append "--prefix=" out)
                        (string-append "--otbdir=" out
                                       "/share/fonts/misc")))))
          ;; Upstream 'make install' also runs mkfontscale/mkfontdir.
          ;; Fontconfig (what Xft and Pango use for .otb) does not need
          ;; fonts.dir, so just install the faces and the license.
          (replace 'install
            (lambda* (#:key outputs #:allow-other-keys)
              (let* ((out (assoc-ref outputs "out"))
                     (font-dir (string-append out "/share/fonts/misc"))
                     (doc-dir (string-append out "/share/doc/font-uw-ttyp0-"
                                             #$version))
                     (fonts (find-files "genotb" "\\.otb$")))
                (when (null? fonts)
                  (error "uw-ttyp0 produced no .otb fonts"))
                (mkdir-p font-dir)
                (mkdir-p doc-dir)
                (for-each (lambda (font)
                            (install-file font font-dir))
                          fonts)
                (install-file "LICENSE" doc-dir)
                (install-file "README" doc-dir)))))))
    (home-page "https://people.mpi-inf.mpg.de/~uwe/misc/uw-ttyp0/")
    (synopsis "Monospace bitmap fonts for X11")
    (description
     "UW ttyp0 is a family of monospaced bitmap fonts covering Latin,
Cyrillic, Greek, Armenian, Georgian, Hebrew, Tifinagh, Thai, Braille and
IPA, plus punctuation, symbols and Powerline delimiters.  This package
installs the OpenType Bitmap (.otb) cuts only, with a slashed zero and
the default curly apostrophe.  The fontconfig family is Ttyp0 OTB.")
    (license (list expat
                   (license "ttyp0"
                            "https://people.mpi-inf.mpg.de/~uwe/misc/uw-ttyp0/"
                            "Fonts and data files are under the ttyp0 License.
The bundled build utilities are under the Expat license.")))))

;; Xft resources (moved from .Xdefaults).
;; Installed to /etc/X11/Xresources and automatically loaded by the system
;; xinitrc below (used when the user has no ~/.xinitrc).
(define xft-resources
  (plain-file "xft-resources"
    "Xft.hinting: true
Xft.autohint: false
Xft.hintstyle: hintslight
Xft.antialias: true
Xft.rgba: none
Xft.lcdfilter: lcddefault
Xcursor.theme: redSGI
"))

;; System fontconfig.  libfontconfig opens the fonts.conf compiled into
;; the store item and does not read /etc/fonts.  FONTCONFIG_FILE, set
;; for every PAM session, selects the file below.  That file includes
;; the stock config and then these rules, so bitmap faces are accepted
;; and the defaults are not thrown away.
(define fontconfig-local-conf
  (plain-file "fonts.local.conf"
    "<?xml version=\"1.0\"?>
<!DOCTYPE fontconfig SYSTEM \"urn:fontconfig:fonts.dtd\">
<fontconfig>
	<description>Local preferences</description>
	<alias>
		<family>serif</family>
		<prefer>
			<family>IBM Plex Serif</family>
			<family>Times New Roman</family>
			<family>New York Small</family>
			<family>SimSun</family>
		</prefer>
	</alias>
	<alias>
		<family>sans-serif</family>
		<prefer>
			<family>IBM Plex Sans</family>
			<family>SF Pro Text</family>
			<family>Source Han Sans</family>
			<family>Helvetica Neue World</family>
		</prefer>
	</alias>
	<alias>
		<family>monospace</family>
		<prefer>
			<family>IBM Plex Mono</family>
			<family>SF Mono</family>
			<family>PragmataPro Liga</family>
			<family>PragmataPro Mono Liga</family>
			<family>PragmataPro</family>
			<family>PragmataPro Mono</family>
		</prefer>
	</alias>
	<alias>
		<family>fantasy</family>
		<prefer>
			<family>Gryffensee Pro</family>
		</prefer>
	</alias>
	<alias>
		<family>cursive</family>
		<prefer>
			<family>Comic Sans MS</family>
		</prefer>
	</alias>
	<alias>
		<family>system-ui</family>
		<prefer>
			<family>SF Pro Text</family>
		</prefer>
	</alias>
	<match>
		<test name=\"prgname\">
			<string>application</string>
		</test>
		<edit name=\"family\" mode=\"prepend\" binding=\"weak\">
			<string>JoyPixels</string>
		</edit>
	</match>
	<match target=\"font\">
		<test name=\"fontformat\" compare=\"not_eq\">
			<string />
		</test>
		<test name=\"family\">
			<string>IBM Plex Mono</string>
		</test>
		<edit name=\"fontfeatures\" mode=\"assign_replace\">
			<string>ss03</string>
		</edit>
	</match>
	<alias binding=\"weak\">
		<family>sans-serif</family>
		<prefer>
			<family>emoji</family>
		</prefer>
	</alias>
	<alias binding=\"weak\">
		<family>serif</family>
		<prefer>
			<family>emoji</family>
		</prefer>
	</alias>
	<alias binding=\"weak\">
		<family>monospace</family>
		<prefer>
			<family>emoji</family>
		</prefer>
	</alias>
	<selectfont>
		<acceptfont>
			<pattern>
				<patelt name=\"outline\"><bool>false</bool></patelt>
			</pattern>
		</acceptfont>
	</selectfont>
	<selectfont>
		<rejectfont>
			<pattern>
				<patelt name=\"family\"><string>DejaVu Sans</string></patelt>
			</pattern>
		</rejectfont>
	</selectfont>
	<selectfont>
		<rejectfont>
			<pattern>
				<patelt name=\"family\"><string>Liberation Mono</string></patelt>
			</pattern>
		</rejectfont>
	</selectfont>
	<selectfont>
		<rejectfont>
			<pattern>
				<patelt name=\"family\"><string>Cantarell</string></patelt>
			</pattern>
		</rejectfont>
	</selectfont>
</fontconfig>
"))

(define fontconfig-fonts-conf
  (mixed-text-file "fonts.conf"
    "<?xml version=\"1.0\"?>
<!DOCTYPE fontconfig SYSTEM \"urn:fontconfig:fonts.dtd\">
<fontconfig>
  <include ignore_missing=\"no\">"
    (file-append (@ (gnu packages fontutils) fontconfig)
                 "/etc/fonts/fonts.conf")
    "</include>
  <include ignore_missing=\"no\">"
    fontconfig-local-conf
    "</include>
</fontconfig>
"))

;; Xmodmap (moved from ~/.Xmodmap)
(define system-xmodmap
  (plain-file "Xmodmap"
    "add mod3 = Scroll_Lock
"))

;; System xinitrc that loads the Xft resources then starts the session.
;; Used by startx/xinit when the user has no ~/.xinitrc.
(define system-xinitrc
  (plain-file "xinitrc"
    "#!/bin/sh
# Load system X resources (Xft etc.)
if [ -r /etc/X11/Xresources ]; then
  xrdb -merge /etc/X11/Xresources
fi
# Apply system Xmodmap
if [ -r /etc/X11/Xmodmap ]; then
  xmodmap /etc/X11/Xmodmap 2>/dev/null || true
fi
# Start the requested client or fall back to fvwm3
if [ $# -gt 0 ]; then
  exec \"$@\"
else
  exec fvwm3
fi
"))

;; --- Emacs packages ---
;; Use latest commits from https://github.com/akirakyle/guix-emacs-latest
;; for packages where Guix lags behind (avy, meow).
;; meow-tree-sitter uses the Guix version (2.0.2) as it is not in the channel.

(define emacs-avy-latest
  (package
    (inherit emacs-avy)
    (version "0.5.0-git")
    (source (origin
              (method git-fetch)
              (uri (git-reference
                    (url "https://github.com/abo-abo/avy")
                    (commit "be612110cb116a38b8603df367942e2bb3d9bdbe")))
              (sha256
               (base32 "0bv65i5n15shiq6cg6a2rvbkf9kigc4920rimn954ahncfn5x73i"))
              (file-name (git-file-name "emacs-avy" version))))))

(define emacs-meow-latest
  (package
    (inherit emacs-meow)
    (version "1.5.0-git")
    (source (origin
              (method git-fetch)
              (uri (git-reference
                    (url "https://github.com/meow-edit/meow")
                    (commit "67e1ee3d99ae284a712565f16d95d4519d1cc9b3")))
              (sha256
               (base32 "1mzn6rkgirwzwxbyfs221bq860cpbav21pkqhdz4aa6gharz0sbl"))
              (file-name (git-file-name "emacs-meow" version))))))

(define emacs-meow-tree-sitter-latest
  (package
    (inherit emacs-meow-tree-sitter)
    (version "2.0.2-git")
    (source (origin
              (method git-fetch)
              (uri (git-reference
                    (url "https://github.com/skissue/meow-tree-sitter")
                    (commit "f050dc0867b7a37efc2c6432b33305a0f14b1029")))
              (sha256
               (base32 "14fvrxpz6lrdqwa540llqjj98m7bdsv1np9nss9bdffckcgxyf7f"))
              (file-name (git-file-name "emacs-meow-tree-sitter" version))))
    (propagated-inputs
     (modify-inputs (package-propagated-inputs emacs-meow-tree-sitter)
       (replace "emacs-meow" emacs-meow-latest)))))

(define emacs-prettier-latest
  (package
    (inherit emacs-prettier)
    (version "0.1.0-git")
    (source (origin
              (method git-fetch)
              (uri (git-reference
                    (url "https://github.com/prettier/prettier-emacs")
                    (commit "29ea00ae63d2b45b5ae86a46a190924f2d589f2c")))
              (sha256
               (base32 "1xz4jva7alrzcgc89zlavb3vidpcw9i2zdh95p4k848ij9dqsd8l"))
              (file-name (git-file-name "emacs-prettier" version))))))

(define herbstluftwm
  (package
    (inherit (@ (gnu packages window-management) herbstluftwm))
    (version "0.9.6")
    (source (origin
              (method url-fetch)
              (uri (string-append
                    "https://herbstluftwm.org/tarballs/herbstluftwm-"
                    version ".tar.gz"))
              (sha256
               (base32
                "1sy6j6616yxyhavswdzb8a6fmb5wvb4mbav1sk0mx0swrlhrg373"))
              (file-name (string-append "herbstluftwm-" version ".tar.gz"))))))


;; --- neuwm / hevel stack ---
;; neuwm needs the pfr forks of neuwld and neuswc (not upstream wld/swc)
;; plus neuipc.  hevel is the scrollable floating compositor that inspired
;; neuwm; it uses the same neuswc.  All are defined here so the config
;; stays a monofile.

(define neuipc
  (let ((commit "d654f2fa0013237f1681fd1d8c6653a38c3cc753"))
    (package
      (name "neuipc")
      (version (git-version "0.1.0" "0" commit))
      (source (origin
                (method git-fetch)
                (uri (git-reference
                      (url "https://codeberg.org/binkd/neuipc")
                      (commit commit)))
                (file-name (git-file-name name version))
                (sha256
                 (base32
                  "12gy6b1fcq2x9jrcm9zbhb33cbjc9awxbbraj99v6ys4lrx77wx3"))))
      (build-system meson-build-system)
      (arguments
       (list #:tests? #f))
      (home-page "https://codeberg.org/binkd/neuipc")
      (synopsis "Unix-socket IPC library for Wayland compositors")
      (description
       "neuipc is a small Unix-domain-socket IPC library used by neuwm.
Clients send one command per line and can subscribe to compositor events.")
      (license isc))))

(define neuwld
  (let ((commit "6707c534f7de3d1e05213db4a46a1e708dcf8be8"))
    (package
      (name "neuwld")
      (version (git-version "0.0" "0" commit))
      (source (origin
                (method git-fetch)
                (uri (git-reference
                      (url "https://git.sr.ht/~pfr/neuwld")
                      (commit commit)))
                (file-name (git-file-name name version))
                (sha256
                 (base32
                  "00c3qp51xx85m3zh462fss5qk4vx48lmgsmrh7c8lsmrsjcvy85h"))))
      (build-system meson-build-system)
      (arguments
       (list #:tests? #f
             ;; Upstream defaults to a static library.  A shared library
             ;; links cleanly into neuswc and neuwm on Guix.
             #:configure-flags
             #~(list "-Ddefault_library=shared"
                     "-Ddrm=enabled"
                     "-Dwayland=enabled")))
      ;; pkg-config loads Requires.private even when linking the shared
      ;; library, so every name in wld.pc has to be visible to dependents.
      (propagated-inputs
       (list fontconfig
             freetype
             libdrm
             pixman
             wayland))
      (native-inputs
       (list pkg-config))
      (home-page "https://git.sr.ht/~pfr/neuwld")
      (synopsis "Wayland drawing library, with lazy shadow buffers")
      (description
       "neuwld is a fork of wld, a primitive drawing library targeted at
Wayland.  This fork lazily allocates shadow buffers so software DRM
(dumb buffers) stays fast enough for neuwm.  The installed pkg-config
file is named @code{wld}.")
      (license expat))))

(define neuswc
  (let ((commit "83609c80d7dd021ba212a21703a0c962c6774b2a"))
    (package
      (name "neuswc")
      (version (git-version "0.0" "0" commit))
      (source (origin
                (method git-fetch)
                (uri (git-reference
                      (url "https://git.sr.ht/~pfr/neuswc")
                      (commit commit)))
                (file-name (git-file-name name version))
                (sha256
                 (base32
                  "067rb168q4r1p4vrlri8sakppvwdr40kzrkcrwikfg1fdwxz0blw"))))
      (build-system meson-build-system)
      (arguments
       (list #:tests? #f
             #:configure-flags
             #~(list "-Dxwayland=enabled"
                     "-Dvideo=drm"
                     "-Dinput=libinput")
             #:phases
             #~(modify-phases %standard-phases
                 ;; The builder cannot install a setuid binary into the
                 ;; store.  privileged-programs makes the setuid copy.
                 (add-after 'unpack 'do-not-install-setuid
                   (lambda _
                     (substitute* "launch/meson.build"
                       (("install_mode: 'rwsr-xr-x',")
                        ""))))
                 ;; Xwayland is only looked up on PATH.  Pin the store path
                 ;; so it works without a profile entry.
                 (add-after 'unpack 'patch-xwayland-path
                   (lambda* (#:key inputs #:allow-other-keys)
                     (substitute* "libswc/xserver.c"
                       (("execlp\\(\"Xwayland\", \"Xwayland\"")
                        (string-append
                         "execl(\""
                         (search-input-file inputs "bin/Xwayland")
                         "\", \"Xwayland\""))))))))
      ;; Same rule as neuwld: swc.pc's Requires.private (wayland-protocols,
      ;; xwayland, wld, ...) must be on PKG_CONFIG_PATH for dependency('swc').
      (propagated-inputs
       (list eudev
             libdrm
             libinput
             libxcb
             libxkbcommon
             neuwld
             pixman
             wayland
             wayland-protocols
             xcb-util-wm
             xorg-server-xwayland))
      (native-inputs
       (list pkg-config))
      (home-page "https://git.sr.ht/~pfr/neuswc")
      (synopsis "Wayland compositor library, with pan and pointer fixes")
      (description
       "neuswc is a fork of swc, a library for writing a small Wayland
compositor.  This fork adds @code{swc_set_pan}, keeps the zoom layer from
being affected by viewport panning, and includes pointer fixes neuwm
depends on.  It installs @command{swc-launch}, @command{swcsnap}, and the
@code{swc} pkg-config file.  Run the setuid @command{swc-launch} from
@file{/run/privileged/bin}, not the copy in the store.")
      (license expat))))

(define neuwm
  (let ((commit "ca950c52a28d1fa04d848856e9652d68f2cf88ce"))
    (package
      (name "neuwm")
      (version (git-version "0.1" "0" commit))
      (source (origin
                (method git-fetch)
                (uri (git-reference
                      (url "https://git.sr.ht/~pfr/neuwm")
                      (commit commit)))
                (file-name (git-file-name name version))
                (sha256
                 (base32
                  "10gv698adrpyvvmnskbmmwnyjkff6v6n52rxvb7brhvhy49mh2gx"))))
      (build-system meson-build-system)
      (arguments
       (list #:tests? #f
             #:phases
             #~(modify-phases %standard-phases
                 (add-after 'unpack 'patch-for-guix
                   (lambda _
                     ;; Install into the package prefix, not /usr/local.
                     (substitute* "meson.build"
                       (("install_dir : '/usr/local/bin',")
                        ""))
                     ;; Guix LuaJIT's pkg-config Cflags already point at
                     ;; include/luajit-2.1, so the extra prefix breaks the build.
                     (substitute* "source/lua-config.c"
                       (("#include <luajit-2.1/lua.h>")
                        "#include <lua.h>")
                       (("#include <luajit-2.1/lauxlib.h>")
                        "#include <lauxlib.h>")
                       (("#include <luajit-2.1/lualib.h>")
                        "#include <lualib.h>"))
                     (setenv "NEUWM_SOURCE" (getcwd))))
                 (add-after 'install 'install-launch-script
                   (lambda _
                     (let ((bin (string-append #$output "/bin"))
                           (doc (string-append #$output "/share/doc/neuwm")))
                       (mkdir-p doc)
                       (install-file
                        (string-append (getenv "NEUWM_SOURCE")
                                       "/example/config.lua")
                        doc)
                       (let ((script (string-append bin "/neuwm-launch")))
                         (call-with-output-file script
                           (lambda (port)
                             (display "#!/bin/sh
# Upstream launch recipe.  Override WLD_DRM_DUMB=0 to use the Intel/Nouveau
# driver instead of dumb buffers.
export WLD_DRM_DUMB=\"${WLD_DRM_DUMB:-1}\"
export XDG_SESSION_DESKTOP=\"${XDG_SESSION_DESKTOP:-neuwm}\"
# swc-launch is setuid.  If XDG_RUNTIME_DIR is unset it mkdir's
# /tmp/XDG_RUNTIME_DIR_$UID as root with mode 0700, and the compositor
# cannot create the keymap file.  Create it as the user first.
if [ -z \"$XDG_RUNTIME_DIR\" ]; then
  export XDG_RUNTIME_DIR=\"/tmp/XDG_RUNTIME_DIR_$(id -u)\"
  # A previous setuid launch may have created this as root.
  if [ -d \"$XDG_RUNTIME_DIR\" ] && [ ! -w \"$XDG_RUNTIME_DIR\" ]; then
    echo \"neuwm-launch: $XDG_RUNTIME_DIR exists but is not writable.\" >&2
    echo \"Remove it (sudo rm -rf $XDG_RUNTIME_DIR) and try again.\" >&2
    exit 1
  fi
  mkdir -p -m 0700 \"$XDG_RUNTIME_DIR\"
fi
exec swc-launch neuwm \"$@\"
" port)))
                         (chmod script #o755)
                         (patch-shebang script))))))))
      (inputs
       (list eudev
             freetype
             libdrm
             libinput
             libxcb
             libxkbcommon
             luajit
             neuipc
             neuswc
             neuwld
             pixman
             wayland
             wayland-protocols
             xcb-util-wm
             xorg-server-xwayland))
      (native-inputs
       (list pkg-config))
      (home-page "https://git.sr.ht/~pfr/neuwm")
      (synopsis "Tiling and floating Wayland compositor")
      (description
       "neuwm is a Wayland compositor based on neuswc, forked from wsxwm and
inspired by hevel.  It tiles and floats, zooms and pans a canvas, and reads
@file{.config/neuwm/config.lua} in your home directory (an example is installed under
@file{share/doc/neuwm}).  Start it from a text console with
@command{neuwm-launch}, which runs the setuid @command{swc-launch}.
@command{neuwmctl} talks to the compositor socket at @file{/tmp/neuwm.sock}.")
      (license isc))))

(define hevel
  (let ((commit "7ef61a5c0d4012417443734919ac723635cd5464"))
    (package
      (name "hevel")
      (version (git-version "0.0" "0" commit))
      (source (origin
                (method git-fetch)
                (uri (git-reference
                      (url "https://git.sr.ht/~dlm/hevel")
                      (commit commit)))
                (file-name (git-file-name name version))
                (sha256
                 (base32
                  "0nizlwd3jrmlix3nnzy376rvqan8rbbzd3n6ww39d33y8nwixpk9"))))
      (build-system gnu-build-system)
      (arguments
       (list #:tests? #f
             ;; Makefile assigns CC = cc and PREFIX = /usr/local.
             ;; Command-line variables override those.
             #:make-flags
             #~(list (string-append "PREFIX=" #$output)
                     "CC=gcc")
             #:phases
             #~(modify-phases %standard-phases
                 (delete 'configure)
                 ;; Default terminal is st-wl.  Point the select-spawn
                 ;; at foot: execlp(term, term, term_flag, app_id) becomes
                 ;; "foot -a foot", and hevel matches that app-id.
                 (add-after 'unpack 'use-foot
                   (lambda _
                     (substitute* "config.def.h"
                       (("st-wl-256color") "foot")
                       (("static const char \\*const term = \"st-wl\";")
                        "static const char *const term = \"foot\";")
                       (("static const char \\*const term_flag = \"-w\";")
                        "static const char *const term_flag = \"-a\";")
                       (("terminal_app_ids\\[\\] = \\{\"st-wl\", \"havoc\", \"alacritty\",")
                        "terminal_app_ids[] = {\"foot\", \"st-wl\", \"havoc\", \"alacritty\","))))
                 (add-after 'install 'install-launch-script
                   (lambda _
                     (let ((script (string-append #$output "/bin/hevel-launch")))
                       (call-with-output-file script
                         (lambda (port)
                           (display "#!/bin/sh
# hevel is started by the setuid swc-launch.  Create the runtime dir
# as the user first, same reason as neuwm-launch.
export WLD_DRM_DUMB=\"${WLD_DRM_DUMB:-1}\"
export XDG_SESSION_DESKTOP=\"${XDG_SESSION_DESKTOP:-hevel}\"
if [ -z \"$XDG_RUNTIME_DIR\" ]; then
  export XDG_RUNTIME_DIR=\"/tmp/XDG_RUNTIME_DIR_$(id -u)\"
  if [ -d \"$XDG_RUNTIME_DIR\" ] && [ ! -w \"$XDG_RUNTIME_DIR\" ]; then
    echo \"hevel-launch: $XDG_RUNTIME_DIR exists but is not writable.\" >&2
    echo \"Remove it (sudo rm -rf $XDG_RUNTIME_DIR) and try again.\" >&2
    exit 1
  fi
  mkdir -p -m 0700 \"$XDG_RUNTIME_DIR\"
fi
exec swc-launch hevel \"$@\"
" port)))
                       (chmod script #o755)
                       (patch-shebang script)))))))
      (inputs
       (list eudev
             freetype
             libdrm
             libinput
             libxcb
             libxkbcommon
             neuswc
             neuwld
             pixman
             wayland
             wayland-protocols
             xcb-util-wm
             xorg-server-xwayland))
      (native-inputs
       (list pkg-config))
      (home-page "https://git.sr.ht/~dlm/hevel")
      (synopsis "Scrollable floating Wayland compositor with mouse chords")
      (description
       "hevel is a floating Wayland compositor on neuswc.  The desktop is an
infinite plane that scrolls on both axes, and commands are mouse chords
rather than key bindings.  Configuration is compile-time via @file{config.h}
(copied from @file{config.def.h}); the default terminal is @command{foot}.
Start it from a text console with @command{hevel-launch}.")
      (license isc))))


(define tohu
  (let ((commit "4e18c2f8f28fc548f8f8c9f91f253bd94c6ea47f"))
    (package
      (name "tohu")
      (version (git-version "0.0" "0" commit))
      (source (origin
                (method git-fetch)
                (uri (git-reference
                      (url "https://git.sr.ht/~shrub900/tohu")
                      (commit commit)))
                (file-name (git-file-name name version))
                (sha256
                 (base32
                  "0ylmliryk3zh7abbhfrfcx3ji3kgiav37gqcw7brzvl38qpyw8ny"))))
      (build-system gnu-build-system)
      (arguments
       (list #:tests? #f
             #:phases
             #~(modify-phases %standard-phases
                 (delete 'configure)
                 ;; build.ninja defaults to pkg-config --static, which fails
                 ;; against the shared neuswc/neuwld.  Drop --static, and
                 ;; point the terminal at foot.
                 (add-after 'unpack 'patch-for-guix
                   (lambda _
                     (substitute* "build.ninja"
                       (("pkg-config --static --libs")
                        "pkg-config --libs"))
                     (substitute* "source/config.h"
                       (("\"st-wl\"") "\"foot\"")
                       (("gallant12x22:size=12") "Screen:size=12"))))
                 (replace 'build
                   (lambda _
                     (setenv "CC" "gcc")
                     (invoke "ninja")))
                 (replace 'install
                   (lambda _
                     (setenv "PREFIX" #$output)
                     (invoke "ninja" "install")))
                 (add-after 'install 'install-launch-script
                   (lambda _
                     (let ((script (string-append #$output "/bin/tohu-launch")))
                       (call-with-output-file script
                         (lambda (port)
                           (display "#!/bin/sh
# tohu is started by the setuid swc-launch.  Create the runtime dir
# as the user first, same reason as neuwm-launch.
export WLD_DRM_DUMB=\"${WLD_DRM_DUMB:-1}\"
export XDG_SESSION_DESKTOP=\"${XDG_SESSION_DESKTOP:-tohu}\"
if [ -z \"$XDG_RUNTIME_DIR\" ]; then
  export XDG_RUNTIME_DIR=\"/tmp/XDG_RUNTIME_DIR_$(id -u)\"
  if [ -d \"$XDG_RUNTIME_DIR\" ] && [ ! -w \"$XDG_RUNTIME_DIR\" ]; then
    echo \"tohu-launch: $XDG_RUNTIME_DIR exists but is not writable.\" >&2
    echo \"Remove it (sudo rm -rf $XDG_RUNTIME_DIR) and try again.\" >&2
    exit 1
  fi
  mkdir -p -m 0700 \"$XDG_RUNTIME_DIR\"
fi
exec swc-launch tohu \"$@\"
" port)))
                       (chmod script #o755)
                       (patch-shebang script)))))))
      (inputs
       (list eudev
             freetype
             libdrm
             libinput
             libxcb
             libxkbcommon
             neuswc
             neuwld
             pixman
             wayland
             wayland-protocols
             xcb-util-wm
             xorg-server-xwayland))
      (native-inputs
       (list (@ (gnu packages build-tools) ninja)
             pkg-config))
      (home-page "https://git.sr.ht/~shrub900/tohu")
      (synopsis "Floating Wayland compositor, reference for neuswc")
      (description
       "tohu is a small floating Wayland compositor on neuswc, forked from
wsxwm.  It is the reference implementation for neuswc features, with
server-side decorations.  Mod+Enter spawns @command{foot}; Mod+d runs @command{neumenu_run}.  Decor and binds are in
@file{source/config.h}.  Start it from a text console with
@command{tohu-launch}.")
      (license isc))))


(define neumenu
  (let ((commit "88d0bd8bb47a3bea4e806087b4be95af226d5bb3"))
    (package
      (name "neumenu")
      (version (git-version "4.6" "0" commit))
      (source (origin
                (method git-fetch)
                (uri (git-reference
                      (url "https://git.sr.ht/~uint/neumenu")
                      (commit commit)))
                (file-name (git-file-name name version))
                (sha256
                 (base32
                  "06lgy5z6ybl6dfhd4m747bqr07r537il9hf8aw352gs4lk5sa150"))))
      (build-system gnu-build-system)
      (arguments
       (list #:tests? #f
             #:make-flags
             #~(list "CC=gcc"
                     (string-append "PREFIX=" #$output)
                     (string-append "SWCPROTO=" #$neuswc
                                    "/share/swc/swc.xml"))
             #:phases
             #~(modify-phases %standard-phases
                 (delete 'configure)
                 ;; /bin/sh does not exist on Guix.
                 (add-after 'unpack 'patch-shell
                   (lambda _
                     (substitute* "neumenu_run"
                       (("\\$\\{SHELL:-\"/bin/sh\"\\}")
                        "${SHELL:-sh}")))))))
      (inputs
       (list fontconfig
             libxkbcommon
             neuswc
             neuwld
             pixman
             wayland))
      (native-inputs
       (list pkg-config
             wayland))
      (home-page "https://git.sr.ht/~uint/neumenu")
      (synopsis "Dynamic menu for Wayland, on wld")
      (description
       "neumenu is a dmenu fork for Wayland compositors built on neuswc.
It installs @command{neumenu}, @command{neumenu_run}, and
@command{neumenu_path}.  Only works with swc-based compositors.")
      (license expat))))



(define mangowm
  (package
    (inherit (@ (gnu packages window-management) mangowm))
    (version "0.19.22")
    (source (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/mangowm/mango/archive/refs/tags/"
                    version ".tar.gz"))
              (sha256
               (base32
                "1g7990rmwpcgwc1wich7sjwhw2r5k4fnn61sg4l8994sdyf39pdx"))
              (file-name (string-append "mangowm-" version ".tar.gz"))))))

(operating-system
  (kernel linux)
  (initrd microcode-initrd)
  (firmware (list linux-firmware))
  ;; Only include the proprietary broadcom-sta module and its blacklist
  ;; when this-hostname is "azealia" (the 2013 Mac Pro).
  (kernel-arguments
   (if (string=? this-hostname "azealia")
       '("modprobe.blacklist=brcmfmac,brcmsmac,bcma,ssb,b43,b43legacy,bcm43xx")
       '()))
  (kernel-loadable-modules
   (if (string=? this-hostname "azealia")
       (list broadcom-sta)
       '()))
  (locale "C.utf8")
  (timezone "Europe/Berlin")
  (keyboard-layout (keyboard-layout "us" "altgr-intl"))
  (host-name this-hostname)
  ;; Tune tunable packages for the host CPU.
  ;; aaliyah = Dell Latitude 5320 (Tiger Lake)
  ;; azealia = 2013 Mac Pro (Ivy Bridge)
  (transformation
   (options->transformation
    `((tune . ,(cond
                ((string=? this-hostname "aaliyah") "tigerlake")
                ((string=? this-hostname "azealia") "ivybridge")
                (else "generic"))))
    ;; Avoid warnings for the many packages that are not marked tunable?
    #:warn? #f))
  (users (cons* (user-account
                  (name "xha")
                  (comment "Xaver Hellauer")
                  (group "users")
                  (home-directory "/home/xha")
                  (supplementary-groups '("wheel" "netdev" "audio" "video" "input" "seat")))
                %base-user-accounts))
  (packages (append (list (specification->package "alsa-utils")
                          (specification->package "emacs-lucid")
                          (specification->package "emacs-guix")
                          emacs-avy-latest
                          emacs-meow-latest
                          emacs-meow-tree-sitter-latest
                          emacs-prettier-latest
			  (specification->package "emacs-vc-fossil")
                          (specification->package "fvwm3")
                          (specification->package "gimp")
                          (specification->package "git")
                          (specification->package "hsetroot")
                          (specification->package "htop")
                          firefox-bin
                          neomacs
                          redsgi-cursors
                          (specification->package "nnn")
                          (specification->package "nsxiv")
                          (specification->package "openssh")
                          (specification->package "rawtherapee")
                          (specification->package "rxvt-unicode")
                          herbstluftwm
                          neuipc
                          neuwld
                          neuswc
                          neuwm
                          hevel
                          tohu
                          neumenu
                          (specification->package "niri")
                          mangowm
                          (specification->package "foot")
                          (specification->package "tmux")
                          (specification->package "vim")
                          (specification->package "xclock")
                          (specification->package "xsetroot")
                          (specification->package "zsh")
                          (specification->package "fastfetch-minimal")
                          (specification->package "font-google-noto-emoji")
                          font-ibm-plex
                          font-uw-ttyp0)
                    %base-packages))
  ;; swc-launch must be setuid root so it can open DRM and input devices
  ;; and then drop privileges.  Guix puts that copy on PATH via
  ;; /run/privileged/bin, ahead of the non-setuid store binary.
  (privileged-programs
   (cons (privileged-program
          (program (file-append neuswc "/bin/swc-launch"))
          (setuid? #t))
         %default-privileged-programs))
  (services
    (cons*
      (simple-service 'nonguix-substitutes guix-service-type
                      (guix-extension
                        (substitute-urls (list "https://substitutes.nonguix.org"))
                        (authorized-keys (list (plain-file "non-guix.pub"
                                 "(public-key (ecc (curve Ed25519) (q #C1FD53E5D4CE971933EC50C9F307AE2171A2D3B52C804642A7A35F84F3A4EA98#)))")))))
      (service startx-command-service-type
               (xorg-configuration
                (keyboard-layout keyboard-layout)
                (extra-config
                 (list
                  ;; Keyboard layout matching the old 00-keyboard.conf
                  "Section \"InputClass\"
        Identifier \"system-keyboard\"
        MatchIsKeyboard \"on\"
        Option \"XkbLayout\" \"us\"
        Option \"XkbModel\" \"pc105\"
        Option \"XkbVariant\" \"altgr-intl\"
        Option \"XkbOptions\" \"compose:menu,rupeesign:4\"
EndSection"
                  ;; Disable DPMS / screen blanking matching the old 10-disable-dpms.conf
                  "Section \"Extensions\"
    Option      \"DPMS\" \"false\"
EndSection

Section \"ServerFlags\"
	Option \"StandbyTime\" \"0\"
	Option \"SuspendTime\" \"0\"
	Option \"OffTime\" \"0\"
	Option \"BlankTime\" \"0\"
EndSection"))))
      (simple-service 'xft-resources
                      etc-service-type
                      `(("fonts/fonts.conf" ,fontconfig-fonts-conf)
                        ("X11/Xresources" ,xft-resources)
                        ("X11/Xmodmap" ,system-xmodmap)
                        ("X11/xinit/xinitrc" ,system-xinitrc)))

      (simple-service 'guix-artwork
                      profile-service-type
                      %base-packages-artwork)
      fontconfig-file-system-service
      (service dbus-root-service-type)
      (service iwd-service-type
               (iwd-configuration
                 (shepherd-provision '(iwd wireless-daemon networking))
                 (config
                   (iwd-settings
                     (general
                       (iwd-general-settings
                         (enable-network-configuration? #t)))
                     (network
                       (iwd-network-settings
                         (enable-ipv6? #t)
                         (name-resolving-service 'resolvconf)))))))
      (service ntp-service-type)
      (service x11-socket-directory-service-type)
      (service alsa-service-type)
      (simple-service 'mozilla-system-env
		      session-environment-service-type
		      '(("MOZ_LEGACY_PROFILES" . "1") ; prevent firefox from creating new profiles after updates
                        ("XCURSOR_THEME" . "redSGI")
                        ("FONTCONFIG_FILE" . "/etc/fonts/fonts.conf")))
      (service seatd-service-type)
      %base-services))
 (bootloader (bootloader-configuration
              (bootloader grub-efi-bootloader)
              (targets (list "/boot/efi"))
              (keyboard-layout keyboard-layout)))

 (swap-devices
  (if (string=? this-hostname "azealia")
      (list (swap-space
             (target (uuid "c47cc434-f51a-47ee-8723-39bbf281a2e7"))))
      '()))

 ;; File systems depend on the machine.
 ;; azealia (2013 Mac Pro): XFS root + EFI
 ;; aaliyah (Dell Latitude 5320): Btrfs root with subvolume + EFI
 (file-systems
  (if (string=? this-hostname "azealia")
      (cons* (file-system
              (mount-point "/boot/efi")
              (device (uuid "D11E-7442" 'fat32))
              (type "vfat"))
             (file-system
              (mount-point "/")
              (device (uuid "af8585c9-9c76-4268-84a1-2a26d89e0f52" 'xfs))
              (type "xfs"))
             %base-file-systems)
      (cons* (file-system
              (mount-point "/")
              (options "subvol=/@guix,compress=zstd:5")
              (device (uuid "8627cce6-a6df-4f9d-ad38-4978b04d5716" 'btrfs))
              (type "btrfs"))
             (file-system
              (mount-point "/boot/efi")
              (device (uuid "A176-94B5" 'fat32))
              (type "vfat"))
             %base-file-systems))))



