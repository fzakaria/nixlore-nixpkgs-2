From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 03 May 2022 20:55:01 +0000
Message-ID: <161788.r961079815@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#pullrequestreview-961079815
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good. Checked also the used repository. Only the patches are too much for me to review, but it does work.

Tested install

- with Plasma ISO on UEFI hardware, LUKS, Pantheon, autologin
- with GNOME ISO on BIOS VM, LUKS, MATE

i have not found any bigger issue

Reviewed-by: davidak <davidak@users.noreply.github.com>
