From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: YouTube tab crashes in recent Firefox (nixpkgs build only)
Date: Thu, 18 Nov 2021 15:16:13 +0000
Message-ID: <146382.c972960376@nixpkgs.nixlore.dev>
In-Reply-To: <146382@nixpkgs.nixlore.dev>
References: <146382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146382#issuecomment-972960376
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/57a7c5de18f9ec98ddffb3b81e1b1b4c4f7ac36b/pkgs/applications/networking/browsers/firefox/common.nix#L44
https://github.com/NixOS/nixpkgs/blob/57a7c5de18f9ec98ddffb3b81e1b1b4c4f7ac36b/pkgs/applications/networking/browsers/firefox/common.nix#L286
we have crashreporter turned off by default for some reason
