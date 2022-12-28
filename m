From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobufc: fix cross compilation
Date: Wed, 28 Dec 2022 09:55:51 +0000
Message-ID: <208083.c1366518442@nixpkgs.nixlore.dev>
In-Reply-To: <208083@nixpkgs.nixlore.dev>
References: <208083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208083#issuecomment-1366518442
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 208083` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- postgresql14Packages.cstore_fdw
- postgresql15Packages.cstore_fdw
- postgresqlPackages.cstore_fdw

  78 packages built:

- acquire (python310Packages.acquire)
- anbox
- apkid
- arch-install-scripts
- bash-preexec
- bashup-events32
- bashup-events44
- bats
- buildah
- collectd
- cri-o
- criu
- crun
- dgoss
- fwupd
- git-ftp
- gnome-firmware
- gnome.gnome-software
- imhex
- ix
- kismet
- krunvm
- libgadu
- libivykis
- libnats-c
- libsForQt5.discover (plasma5Packages.discover)
- lxd
- mapserver
- mons
- msmtp
- nsjail
- ocserv
- packcc
- pantheon.elementary-greeter
- pantheon.switchboard-plug-about
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pdf2odt
- podman
- postgresql11Packages.cstore_fdw
- postgresql11Packages.postgis
- postgresql12Packages.cstore_fdw
- postgresql12Packages.postgis
- postgresql13Packages.cstore_fdw
- postgresql13Packages.postgis
- postgresqlPackages.postgis (postgresql14Packages.postgis)
- postgresql15Packages.postgis
- protobufc
- purple-googlechat
- purple-hangouts
- python310Packages.dissect
- python310Packages.dissect-target
- python310Packages.karton-autoit-ripper
- python310Packages.karton-config-extractor
- python310Packages.karton-yaramatcher
- python310Packages.malduck
- python310Packages.yara-python
- python39Packages.acquire
- python39Packages.dissect
- python39Packages.dissect-target
- python39Packages.karton-autoit-ripper
- python39Packages.karton-config-extractor
- python39Packages.karton-yaramatcher
- python39Packages.malduck
- python39Packages.yara-python
- riemann_c_client
- shunit2
- spyre
- stacs
- syslogng
- ttwatch
- umurmur
- unbound-full
- volatility3
- yadm
- yara
- zbackup
