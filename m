From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloak: specify platforms
Date: Tue, 15 Feb 2022 15:40:05 +0000
Message-ID: <160168.c1040425513@nixpkgs.nixlore.dev>
In-Reply-To: <160168@nixpkgs.nixlore.dev>
References: <160168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160168#issuecomment-1040425513
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No platforms specified so far.
> 
> buildRustPackage defaults to rust's platforms (`platforms.linux ++ platforms.darwin`), which has been set here:
> 
> https://github.com/NixOS/nixpkgs/blob/9ec2ae338b52a0e4b95274220576129a3bb7a371/pkgs/build-support/rust/build-rust-package/default.nix#L156-L159

Thank you.
