From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch to specialisation does not work
Date: Tue, 03 Nov 2020 17:13:27 +0000
Message-ID: <92999.c721263257@nixpkgs.nixlore.dev>
In-Reply-To: <92999@nixpkgs.nixlore.dev>
References: <92999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92999#issuecomment-721263257
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note: unless this is fixed for systemd-boot, users with a ZFS root, such as myself, cannot use specialisations, as grub has issues with a ZFS root that only Ubuntu seems to have fixed, as far as I know. And funtoo, I think...
