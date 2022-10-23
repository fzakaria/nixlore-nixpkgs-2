From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebCord
Date: Sun, 23 Oct 2022 05:51:13 +0000
Message-ID: <183061.c1288012497@nixpkgs.nixlore.dev>
In-Reply-To: <183061@nixpkgs.nixlore.dev>
References: <183061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183061#issuecomment-1288012497
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a derivation that doesn't use dream2nix, and it's available at https://github.com/epetousis/dotfiles/tree/main/overlays/webcord if it's of any use. The SIGTRAP issue was just a bad Electron version, from what I could tell. I haven't submitted this to nixpkgs yet purely because I want #189539 merged first.
