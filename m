From: "dmedinag" <dmedinag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terraform_0_13 providing wrong terraform version
Date: Tue, 20 Oct 2020 09:13:09 +0000
Message-ID: <101129.c712711434@nixpkgs.nixlore.dev>
In-Reply-To: <101129@nixpkgs.nixlore.dev>
References: <101129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101129#issuecomment-712711434
X-GitHub-Login: dmedinag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, after running `nix-channel --update` my system metadata is now

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(dmedinag): `"home-manager, nixpkgs-21.03pre246624.cfed29bfcb2"`
 - nixpkgs: `/Users/dmedinag/.nix-defexpr/channels/nixpkgs

Thanks for the prompt response @timstott !
