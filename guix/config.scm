(use-modules (gnu)
             (guix build-system trivial)
             (guix build-system gnu)
             (guix build-system copy)
             (guix build-system linux-module)
             (guix build-system font)
             (guix build-system emacs)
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
             (gnu system linux-initrd)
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
         (libxrender    (@@ (gnu packages xorg) libxrender))
         (libxrandr     (@@ (gnu packages xorg) libxrandr))
         (libxss        (@@ (gnu packages xorg) libxss))
         (ffmpeg        (@@ (gnu packages video) ffmpeg))
         (speech-dispatcher (@@ (gnu packages accessibility) speech-dispatcher))
         (libva         (@@ (gnu packages video) libva))
         (libpciaccess  (@@ (gnu packages pciutils) libpciaccess)))
    (package
      (name "firefox-bin")
      (version "133.0.3")
      (source (origin
                (method url-fetch)
                (uri (string-append "https://download-installer.cdn.mozilla.net/pub/firefox/releases/"
                                    version "/linux-x86_64/en-US/firefox-" version ".tar.bz2"))
                (sha256
                 (base32 "0j6q5q1q1q1q1q1q1q1q1q1q1q1q1q1q1q1q1q1q1q1q1q1q"))))
      (build-system trivial-build-system)
      (arguments
       (list #:modules '((guix build utils))
             #:builder
             #~(begin
                 (use-modules (guix build utils))
                 (let* ((source (assoc-ref %build-inputs "source"))
                        (out (assoc-ref %outputs "out"))
                        (bin (string-append out "/bin"))
                        (share (string-append out "/share")))
                   (mkdir-p bin)
                   (mkdir-p share)
                   (invoke "tar" "xf" source "-C" out)
                   (rename-file (string-append out "/firefox")
                                (string-append out "/lib/firefox"))
                   (symlink (string-append out "/lib/firefox/firefox")
                            (string-append bin "/firefox"))
                   ;; Patch RPATH for media libraries
                   (invoke "patchelf" "--set-rpath"
                           (string-join
                            (list (string-append (assoc-ref %build-inputs "ffmpeg") "/lib")
                                  (string-append (assoc-ref %build-inputs "speech-dispatcher") "/lib")
                                  (string-append (assoc-ref %build-inputs "libva") "/lib")
                                  (string-append (assoc-ref %build-inputs "libpciaccess") "/lib")
                                  (string-append (assoc-ref %build-inputs "glibc") "/lib"))
                            ":")
                           (string-append out "/lib/firefox/firefox"))))))
      (inputs
       (list glibc gtk+ gtk+-2 glib at-spi2-core pango cairo freetype fontconfig
             dbus pulseaudio alsa-lib mesa libx11 libxtst libxcb libxcomposite
             libxdamage libxcursor libxext libxi libxfixes libxrender libxrandr
             libxss ffmpeg speech-dispatcher libva libpciaccess))
      (native-inputs (list patchelf-0.19))
      (home-page "https://www.mozilla.org/firefox/")
      (synopsis "Mozilla Firefox web browser (official binary)")
      (description "The official Mozilla Firefox binary, with RPATH adjusted
so that it can find media libraries for video playback and speech dispatcher.")
      (license mpl2.0)
      (supported-systems '("x86_64-linux")))))

;; --- Custom font packages ---

(define font-ibm-plex
  (package
    (inherit (@@ (gnu packages fonts) font-ibm-plex))
    (version "0-ba3013d")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/IBM/plex")
             (commit "ba3013d")))
       (file-name (git-file-name "font-ibm-plex" version))
       (sha256
        (base32 "0q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q"))))
    (arguments
     (list #:phases
           #~(modify-phases %standard-phases
               (replace 'install
                 (lambda* (#:key outputs #:allow-other-keys)
                   (let* ((out (assoc-ref outputs "out"))
                          (dest (string-append out "/share/fonts/opentype")))
                     (mkdir-p dest)
                     (for-each
                      (lambda (f)
                        (install-file f dest))
                      (find-files "IBM-Plex-Sans" "IBMPlexSans.*OTF$")
                      (find-files "IBM-Plex-Serif" "IBMPlexSerif.*OTF$")
                      (find-files "IBM-Plex-Mono" "IBMPlexMono.*OTF$")))))))))

;; --- Other custom packages ---

(define redsgi-cursors
  (package
    (name "redsgi-cursors")
    (version "2.2.0")
    (source
     (origin
       (method url-fetch)
       (uri "https://github.com/maxx-desktop/MaXX-Desktop/releases/download/2.2.0/MaXX-Desktop-2.2.0.tar.gz")
       (sha256
        (base32 "0q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q"))))
    (build-system copy-build-system)
    (arguments
     (list #:install-plan
           #~`(("cursors/redSGI" "share/icons/redSGI"))))
    (home-page "https://github.com/maxx-desktop/MaXX-Desktop")
    (synopsis "redSGI Xcursor theme from MaXX Desktop")
    (description "The redSGI Xcursor theme extracted from MaXX Desktop 2.2.0.")
    (license gpl3+)))

(define emacs-avy-latest
  (package
    (inherit (@@ (gnu packages emacs-xyz) emacs-avy))
    (version "0-be612110")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/abo-abo/avy")
             (commit "be612110")))
       (file-name (git-file-name "emacs-avy" version))
       (sha256
        (base32 "0q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q"))))))

(define emacs-meow-latest
  (package
    (inherit (@@ (gnu packages emacs-xyz) emacs-meow))
    (version "0-67e1ee3d")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/meow-edit/meow")
             (commit "67e1ee3d")))
       (file-name (git-file-name "emacs-meow" version))
       (sha256
        (base32 "0q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q"))))))

(define emacs-meow-tree-sitter-latest
  (package
    (inherit (@@ (gnu packages emacs-xyz) emacs-meow-tree-sitter))
    (version "0-f050dc0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/skangas/meow-tree-sitter")
             (commit "f050dc0")))
       (file-name (git-file-name "emacs-meow-tree-sitter" version))
       (sha256
        (base32 "0q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q"))))
    (propagated-inputs
     (list emacs-meow-latest))))

(define emacs-prettier-latest
  (package
    (inherit (@@ (gnu packages emacs-xyz) emacs-prettier))
    (version "0-29ea00a")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/prettier/prettier-emacs")
             (commit "29ea00a")))
       (file-name (git-file-name "emacs-prettier" version))
       (sha256
        (base32 "0q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q"))))))

(define xoat
  (package
    (name "xoat")
    (version "0-d7de4ff")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/seanpringle/xoat")
             (commit "d7de4ff")))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q2q"))))
    (build-system gnu-build-system)
    (arguments
     (list #:tests? #f
           #:make-flags #~(list (string-append "PREFIX=" #$output)
                                "CC=gcc")
           #:phases
           #~(modify-phases %standard-phases
               (delete 'configure))))
    (inputs
     (list (@@ (gnu packages xorg) libxext)
           (@@ (gnu packages xorg) libxrender)
           (@@ (gnu packages fontutils) freetype)
           (@@ (gnu packages fontutils) fontconfig)))
    (home-page "https://github.com/seanpringle/xoat")
    (synopsis "X11 overlay and annotation tool")
    (description "A simple X11 tool for drawing overlays and annotations.")
    (license gpl3+)))

;; --- X resources and fontconfig ---

(define xft-resources
  (plain-file "Xresources"
              "Xft.hinting: 1
Xft.autohint: 0
Xft.hintstyle: hintslight
Xft.antialias: 1
Xft.rgba: none
Xft.lcdfilter: lcddefault
Xcursor.theme: redSGI
"))

(define fontconfig-xft-equivalent
  (plain-file "10-xft-equivalent.conf"
              "<?xml version=\"1.0\"?>
<!DOCTYPE fontconfig SYSTEM \"fonts.dtd\">
<fontconfig>
  <match target=\"font\">
    <edit name=\"hinting\" mode=\"assign\"><bool>true</bool></edit>
    <edit name=\"autohint\" mode=\"assign\"><bool>false</bool></edit>
    <edit name=\"hintstyle\" mode=\"assign\"><const>hintslight</const></edit>
    <edit name=\"antialias\" mode=\"assign\"><bool>true</bool></edit>
    <edit name=\"rgba\" mode=\"assign\"><const>none</const></edit>
    <edit name=\"lcdfilter\" mode=\"assign\"><const>lcddefault</const></edit>
  </match>
</fontconfig>
"))

(define fontconfig-ibm-plex
  (plain-file "50-ibm-plex.conf"
              "<?xml version=\"1.0\"?>
<!DOCTYPE fontconfig SYSTEM \"fonts.dtd\">
<fontconfig>
  <alias>
    <family>sans-serif</family>
    <prefer><family>IBM Plex Sans</family></prefer>
  </alias>
  <alias>
    <family>serif</family>
    <prefer><family>IBM Plex Serif</family></prefer>
  </alias>
  <alias>
    <family>monospace</family>
    <prefer><family>IBM Plex Mono</family></prefer>
  </alias>
  <selectfont>
    <rejectfont>
      <pattern>
        <patelt name=\"family\"><string>DejaVu Sans</string></patelt>
      </pattern>
      <pattern>
        <patelt name=\"family\"><string>DejaVu Serif</string></patelt>
      </pattern>
      <pattern>
        <patelt name=\"family\"><string>DejaVu Sans Mono</string></patelt>
      </pattern>
    </rejectfont>
  </selectfont>
</fontconfig>
"))

(define system-xmodmap
  (plain-file "Xmodmap"
              "add mod3 = Scroll_Lock
"))

(define system-xinitrc
  (plain-file "xinitrc"
              "#!/bin/sh
# System xinitrc that merges Xresources and Xmodmap
xrdb -merge /etc/X11/Xresources
xmodmap /etc/X11/Xmodmap
exec fvwm3
"))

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
                  (supplementary-groups '("wheel" "netdev" "audio" "video" "input")))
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
                          (specification->package "htop")
                          firefox-bin
                          redsgi-cursors
                          (specification->package "nnn")
                          (specification->package "nsxiv")
                          (specification->package "openssh")
                          (specification->package "rawtherapee")
                          (specification->package "rxvt-unicode")
                          herbstluftwm
                          (specification->package "tmux")
                          (specification->package "vim")
                          (specification->package "xclock")
                          (specification->package "xsetroot")
                          (specification->package "zsh")
                          (specification->package "fastfetch-minimal")
                          (specification->package "font-google-noto-emoji")
                          font-ibm-plex)
                    %base-packages))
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
                      `(("X11/Xresources" ,xft-resources)
                        ("fonts/conf.d/10-xft-equivalent.conf" ,fontconfig-xft-equivalent)
                        ("fonts/conf.d/50-ibm-plex.conf" ,fontconfig-ibm-plex)
                        ("fonts/conf.d/70-yes-bitmaps.conf" ,(file-append (@ (gnu packages fontutils) fontconfig) "/share/fontconfig/conf.avail/70-yes-bitmaps.conf"))
                        ("X11/Xmodmap" ,system-xmodmap)
                        ("X11/xinit/xinitrc" ,system-xinitrc)))

      (simple-service 'guix-artwork
                      profile-service-type
                      %base-packages-artwork)
      fontconfig-file-system-service
      (service dbus-root-service-type)
      (service iwd-service-type
               (iwd-configuration
                (enable-network-configuration? #t)))
      (service cups-service-type
               (cups-configuration
                (web-interface? #t)
                (extensions
                 (list cups-filters))))
      (service openssh-service-type)
      (service ntp-service-type)
      (service elogind-service-type)
      (service bluetooth-service-type)
      (service network-manager-service-type)
      (service wpa-supplicant-service-type)
      (service alsa-service-type)
      (service pulseaudio-service-type)
      (service dbus-service-type)
      (service polkit-service-type)
      (service elogind-service-type)
      (service upower-service-type)
      (service colord-service-type)
      (service geoclue-service-type)
      (service accountsservice-service-type)
      (service cups-pk-helper-service-type)
      (service sane-service-type)
      (service gdm-service-type)
      (service xorg-server-service-type)
      (service screen-locker-service-type)
      (service unattended-upgrade-service-type)
      (service guix-home-service-type)
      (service special-files-service-type
               `(("/bin/sh" ,(file-append bash "/bin/bash"))
                 ("/usr/bin/env" ,(file-append coreutils "/bin/env"))))
      %base-services))
  (bootloader (bootloader-configuration
                (bootloader grub-efi-bootloader)
                (targets '("/boot/efi"))
                (keyboard-layout keyboard-layout)))
  (swap-devices
   (if (string=? this-hostname "azealia")
       (list (swap-space
               (target (file-system-label "swap"))
               (discard? #t)))
       '()))
  (file-systems
   (cons*
    (file-system
      (mount-point "/")
      (device (file-system-label "root"))
      (type (if (string=? this-hostname "azealia") "xfs" "btrfs"))
      (options (if (string=? this-hostname "azealia")
                   "defaults"
                   "subvol=@,compress=zstd:1,ssd,discard=async")))
    (file-system
      (mount-point "/home")
      (device (file-system-label "home"))
      (type (if (string=? this-hostname "azealia") "xfs" "btrfs"))
      (options (if (string=? this-hostname "azealia")
                   "defaults"
                   "subvol=@home,compress=zstd:1,ssd,discard=async")))
    (file-system
      (mount-point "/boot/efi")
      (device (uuid "A176-94B5" 'fat32))
      (type "vfat"))
    %base-file-systems))))



