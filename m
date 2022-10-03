From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.19 -> 6.0
Date: Mon, 03 Oct 2022 09:02:05 +0000
Message-ID: <194199.c1265142246@nixpkgs.nixlore.dev>
In-Reply-To: <194199@nixpkgs.nixlore.dev>
References: <194199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194199#issuecomment-1265142246
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running build test against some of reverse dependencies: `apparmor-bin-utils apparmor-parser apparmor-utils audacity audacity-gtk2 audacity-gtk3 audit autofs5 ceph ceph-dev dbus-broker duperemove envoy gfxtablet glibcInfo glibcLocales glibcLocalesUtf8 glibc_memusage ike input-utils jujuutils klibc libapparmor libceph librseq linuxptp musl mythtv nbd oprofile sc-controller steamcontroller systemd systemdMinimal systemdStage1 systemdStage1Network tenacity trafficserver uclibc uclibc-ng udev`

UPDATE: built fine on `x84_64-linux`.
