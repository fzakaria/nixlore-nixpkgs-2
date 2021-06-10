From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse3: 3.10.3 -> 3.10.4
Date: Thu, 10 Jun 2021 04:19:52 +0000
Message-ID: <126342.c858287099@nixpkgs.nixlore.dev>
In-Reply-To: <126342@nixpkgs.nixlore.dev>
References: <126342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126342#issuecomment-858287099
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126342` at 6bae461a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- pig
- spark

  2 packages failed to build:

- hpe-ltfs <https://gist.github.com/539021426a820186dd4c7d6edde0d338>
- ori <https://gist.github.com/8f8b421fb22db7f6810a2bbec3f28d3c>

  156 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- backintime (backintime-qt)
- bareos
- bootiso
- borgbackup
- borgmatic
- bubblemail
- bup
- calls
- ...

  103 packages built successfully:

- _9pfs
- acd-cli
- adbfs-rootless
- aefs
- afflib
- afpfs-ng
- afuse
- android-file-transfer
- apfs-fuse
- appimagekit
- apt-cacher-ng
- archivemount
- avfs
- backintime-common
- bindfs
- blobfuse
- boxfs
- btfs
- buildah
- casync
- chunkfs
- ciopfs
- cromfs
- cryptomator
- curlftpfs
- darling-dmg
- dislocker
- disorderfs
- djmount
- encfs
- erofs-utils
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- exfat
- flatpak
- fuse
- fuse-7z-ng
- fuse-overlayfs
- fuse3
- fuseiso
- glusterfs
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.cheese
- gnome.gnome-remote-desktop
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgdata (gnome.libgdata)
- gnome.nautilus
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- gphoto2fs
- grub2 (grub2_full ,grub2_light)
- haskellPackages.HFuse
- httpfs2
- hubicfuse
- ifuse
- jmtpfs
- libnbd
- lispPackages.cl-fuse
- lxcfs
- megatools
- mhddfs
- mp3fs
- mtpfs
- obexfs
- ostree
- pcloud
- podman
- python38Packages.fuse
- python38Packages.fusepy
- python38Packages.llfuse
- python38Packages.pyfuse3
- python39Packages.fuse
- python39Packages.fusepy
- python39Packages.llfuse
- python39Packages.pyfuse3
- rabbitvcs
- rclone
- rewritefs
- rmfuse
- rmount
- romdirfs
- s3backer
- s3fs
- s3ql
- skopeo
- smbnetfs
- sqlar
- squashfuse
- sshfs (sshfs-fuse)
- svnfs
- swtpm
- telepresence
- udisks (udisks2)
- unionfs-fuse
- vmfs-tools
- wdfs
- wiimms-iso-tools
- wimlib
- x2goserver
- xdg-desktop-portal
- xtreemfs
- zkfuse

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
