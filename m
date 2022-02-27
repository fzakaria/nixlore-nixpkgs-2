From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 27 Feb 2022 17:03:11 +0000
Message-ID: <161788.c1053616394@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1053616394
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simplified the calamares-nixos-extensions a bit: https://github.com/bobvanderlinden/nixpkgs/commit/c34a68844fa5ffdb23cc9a628f963ef7d32c6ead

I also worked on making sure I could run calamares inside a VM more easily without rebuilding the ISO (it was slow on my laptop): https://github.com/bobvanderlinden/nixpkgs/tree/calamares-nixos
