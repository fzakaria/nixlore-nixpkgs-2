From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texinfo: texinfoInteractive t/malformed-split.sh hangs
Date: Thu, 07 Jan 2021 16:41:00 +0000
Message-ID: <108675.c756231366@nixpkgs.nixlore.dev>
In-Reply-To: <108675@nixpkgs.nixlore.dev>
References: <108675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108675#issuecomment-756231366
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebooting and switching terminal/shell didn't help.

it works for me on 950c5e1879e57d9aedf64db53b4ec6f59f2ac17f (after a 'nixos-rebuild switch') though, so I can bisect where it started going wrong for me...
