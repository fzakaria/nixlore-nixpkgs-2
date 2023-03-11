From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs.python39Packages.cartopy
Date: Sat, 11 Mar 2023 23:35:19 +0000
Message-ID: <220607.c1465050099@nixpkgs.nixlore.dev>
In-Reply-To: <220607@nixpkgs.nixlore.dev>
References: <220607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220607#issuecomment-1465050099
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rodrum  I can confirm build failure inside `nixos/nix` docker image

this has been fixed in latest nixpkgs run `nix-channel --update`  and try again
