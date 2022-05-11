From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libreoffice-qt` Fails to Build
Date: Wed, 11 May 2022 02:25:39 +0000
Message-ID: <165174.c1123110553@nixpkgs.nixlore.dev>
In-Reply-To: <165174@nixpkgs.nixlore.dev>
References: <165174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165174#issuecomment-1123110553
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this is happening again now: `libreoffice-qt` cannot find KF5 headers again.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5-xanmod1, NixOS, 22.05 (Quokka), 22.05.20220510.f419dc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `/nix/store/hpbwhyi4889j5bfv8jdmlphqk3494z3h-source`
