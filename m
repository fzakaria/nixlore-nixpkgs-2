From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] iso-image: Fix GRUB graphical menu on AArch64
Date: Mon, 03 May 2021 23:01:22 +0000
Message-ID: <119974.c831588303@nixpkgs.nixlore.dev>
In-Reply-To: <119974@nixpkgs.nixlore.dev>
References: <119974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119974#issuecomment-831588303
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll merge this soon unless someone has issues with the changes.

It'll unblock the next PR on the chain of PR (#121450).

Note that a further PR will still be needed for using the UEFI iso on many ARM targets, which is still WIP due to long-winded testing.
