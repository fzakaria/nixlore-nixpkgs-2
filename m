From: "oldlamps" <oldlamps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeTube Not Playing Audio On Pop!_OS 22.04
Date: Tue, 28 Feb 2023 11:02:29 +0000
Message-ID: <208149.c1447981262@nixpkgs.nixlore.dev>
In-Reply-To: <208149@nixpkgs.nixlore.dev>
References: <208149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208149#issuecomment-1447981262
X-GitHub-Login: oldlamps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this same issue on a fresh install of FreeTube.  The fix related to https://github.com/NixOS/nixpkgs/issues/158474 does not appear to have gone through for non-NixOS users, possibly?

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.11-76060111-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(oldlamps): `"nixpkgs"`
 - nixpkgs: `/home/oldlamps/.nix-defexpr/channels/nixpkgs
