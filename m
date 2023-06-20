From: "da-the-dev" <da-the-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG]: e2fsck has unsupported feature(s): FEATURE_C12
Date: Tue, 20 Jun 2023 10:58:28 +0000
Message-ID: <229450.c1598560094@nixpkgs.nixlore.dev>
In-Reply-To: <229450@nixpkgs.nixlore.dev>
References: <229450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229450#issuecomment-1598560094
X-GitHub-Login: da-the-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to dualboot Arch and nixos and get this error during installation. I chose the option "Install alongside". I've tried to install the freshest e2fsck manually, but to no avail. Is it possible to dualboot this way, or should I completely reinstall?

I even tried an older version of nixos, [nixos-plasma5-22.05.998.d17a56d90ec-x86_64-linux](https://releases.nixos.org/nixos/22.05/nixos-22.05.998.d17a56d90ec), but that also didn't work.

I tried installing on a fresh VM and everything went smoothly, so Arch must be somehow interfering with the install.
