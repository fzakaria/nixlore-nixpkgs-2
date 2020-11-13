From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: update guile to current version
Date: Fri, 13 Nov 2020 16:32:09 +0000
Message-ID: <103209.c726862699@nixpkgs.nixlore.dev>
In-Reply-To: <103209@nixpkgs.nixlore.dev>
References: <103209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103209#issuecomment-726862699
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ceph ceph-client

These are failing due to https://github.com/NixOS/nixpkgs/pull/101636#issuecomment-726857343

> automysqlbackup collectd collectd-data docker-machine-kvm docker-machine-kvm2 easysnap gnome3.gnome-boxes grub2 grub2_efi grub2_pvgrub_image grub2_xen gsmartcontrol

These currently `nixpkgs-review` successfully for me. (did not build the rest yet)
