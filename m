From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cargo-watch` build failure on aarch64-darwin
Date: Sun, 13 Mar 2022 19:23:21 +0000
Message-ID: <146349.c1066165787@nixpkgs.nixlore.dev>
In-Reply-To: <146349@nixpkgs.nixlore.dev>
References: <146349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146349#issuecomment-1066165787
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In lieu of not being able to use `cargo-watch` on an M1 through nix, I've now got all this running through Docker and the `nixos/nix` image, but it ain't pretty yet and isn't ready for sharing. I might even go so far as to just put my whole dev environment in this eventually.
