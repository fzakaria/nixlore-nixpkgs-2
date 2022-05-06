From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwbuilder fails to start on sway/wayland
Date: Fri, 06 May 2022 22:28:10 +0000
Message-ID: <171845.c1120054116@nixpkgs.nixlore.dev>
In-Reply-To: <171845@nixpkgs.nixlore.dev>
References: <171845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171845#issuecomment-1120054116
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/65399
```
Firewall Builder GUI 6.0.0-rc1
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/33b55fvq7v9rp68g24djjk9rr3hb4rn0-bash-interactive-5.1-p16/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/4q49m81fzcwycnfspwbsc1iqk12qxpyq-patchelf-0.14.5/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/k0np19xv7wjc1grhrb2y6r85qiv1cikd-gcc-wrapper-11.2.0/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/1wbkdhc44n09f6mhdw7y0d8dlkck29m9-gcc-11.2.0/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/94rpgjbiayhb43vd3akm0fl8swgswqhq-glibc-2.34-115-bin/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/f5vc4i92d0412g1bl3cjqb4d5pk661k6-coreutils-9.0/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/n7p9j0nfywa85cisl7c1l7wzb8n7s9rq-binutils-wrapper-2.38/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/vzsqcldzq3y8cwj0mr8pbc6x9w1jmfj1-binutils-2.38/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/vbfvsmzm9ckqdj4zdbdw743p0xs80h2c-fwbuilder-6.0.0-rc1/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/g1jc160jp4063xq2y1ll939nw6l8albb-findutils-4.9.0/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/yjq4by8a5rp4ggll3082mrb1fmpai9cl-diffutils-3.8/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/phfby2kj0vk1c8a5sc58i2zakdz2l771-gnused-4.8/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/ykyw3g57pc61b24cn06kgyngsq4azh7y-gnugrep-3.7/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/s4q2kylscmz7v5znpbz95rjkai0m16y8-gawk-5.1.1/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/7dc5r0a6xy7mglbi57hmhvcwm1nqjwiz-gnutar-1.34/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/13y9c8f2jxwmszbnlp86qrzb1bvyl95a-gzip-1.12/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/6ka6x238gwc0dxwvv32g8xl9l4wbnkqj-bzip2-1.0.6.0.2-bin/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/pi4giz86cn828bd2hlv3sbdxg4k55531-gnumake-4.3/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/s7r5cnjj4zy41g2nql3vf2ivr09wfm5p-bash-5.1-p16/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/vrail3wxl4i3vh288p2c0z01gs63fvrq-patch-2.7.6/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/0fnnx443l6107v99719vd9n04wrznmas-xz-5.2.5-bin/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/anthonyjrabbito/.nix-profile/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/anthonyjrabbito/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.15.3/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.15.3/plugins/platforms/libqwayland-egl.so"
Found metadata in lib /nix/store/il6brixq7m3b0xpps366mdzi787l0wfv-qtwayland-5.15.3-bin/lib/qt-5.15.3/plugins/platforms/libqwayland-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("wayland-egl")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.15.3/plugins/platforms/libqwayland-generic.so"
Found metadata in lib /nix/store/il6brixq7m3b0xpps366mdzi787l0wfv-qtwayland-5.15.3-bin/lib/qt-5.15.3/plugins/platforms/libqwayland-generic.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland"
        ]
    },
    "archreq": 0,
    "className": "QWaylandIntegrationPlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("wayland")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.15.3/plugins/platforms/libqwayland-xcomposite-egl.so"
Found metadata in lib /nix/store/il6brixq7m3b0xpps366mdzi787l0wfv-qtwayland-5.15.3-bin/lib/qt-5.15.3/plugins/platforms/libqwayland-xcomposite-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("wayland-xcomposite-egl")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.15.3/plugins/platforms/libqwayland-xcomposite-glx.so"
Found metadata in lib /nix/store/il6brixq7m3b0xpps366mdzi787l0wfv-qtwayland-5.15.3-bin/lib/qt-5.15.3/plugins/platforms/libqwayland-xcomposite-glx.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-glx"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeGlxPlatformIntegrationPlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("wayland-xcomposite-glx")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/vbfvsmzm9ckqdj4zdbdw743p0xs80h2c-fwbuilder-6.0.0-rc1/bin/platforms" ...
Cannot load library /nix/store/il6brixq7m3b0xpps366mdzi787l0wfv-qtwayland-5.15.3-bin/lib/qt-5.15.3/plugins/platforms/libqwayland-generic.so: (/nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib/libpthread.so.0: version `GLIBC_PRIVATE' not found (required by /nix/store/qjgj2642srlbr59wwdihnn66sw97ming-glibc-2.33-123/lib/librt.so.1))
QLibraryPrivate::loadPlugin failed on "/nix/store/il6brixq7m3b0xpps366mdzi787l0wfv-qtwayland-5.15.3-bin/lib/qt-5.15.3/plugins/platforms/libqwayland-generic.so" : "Cannot load library /nix/store/il6brixq7m3b0xpps366mdzi787l0wfv-qtwayland-5.15.3-bin/lib/qt-5.15.3/plugins/platforms/libqwayland-generic.so: (/nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib/libpthread.so.0: version `GLIBC_PRIVATE' not found (required by /nix/store/qjgj2642srlbr59wwdihnn66sw97ming-glibc-2.33-123/lib/librt.so.1))"
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.

fish: Job 1, 'QT_DEBUG_PLUGINS=1 fwbuilder' terminated by signal SIGABRT (Abort)
```
