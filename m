From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate BLS files when GRUB is enabled
Date: Fri, 21 Aug 2020 15:39:32 +0000
Message-ID: <94038.c678356450@nixpkgs.nixlore.dev>
In-Reply-To: <94038@nixpkgs.nixlore.dev>
References: <94038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94038#issuecomment-678356450
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this may be out of scope for the moment, but could we make grub2 actually *follow* the BLS spec, i.e. have grub parse the `BLS` entries?
I think fedora does things like that and there is also https://aur.archlinux.org/packages/grub-blscfg/
