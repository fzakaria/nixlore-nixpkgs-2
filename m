From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mauikit-imagetools
Date: Sat, 13 May 2023 08:27:39 +0000
Message-ID: <229077.c1546596313@nixpkgs.nixlore.dev>
In-Reply-To: <229077@nixpkgs.nixlore.dev>
References: <229077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229077#issuecomment-1546596313
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aktaboot greetings!

I can confirm that it fails to build on unstable but it builds on latest master

`nix build github:nixos/nixpkgs?rev=1f68716877f8fde4c9f70ee2b237b3f405792b98#libsForQt5.mauikit-imagetools`
