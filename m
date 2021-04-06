From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toybox: fetchTarball uses toybox's tar implementation and fails
Date: Tue, 06 Apr 2021 09:46:05 +0000
Message-ID: <118651.c813986020@nixpkgs.nixlore.dev>
In-Reply-To: <118651@nixpkgs.nixlore.dev>
References: <118651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118651#issuecomment-813986020
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce. I saved your code as `shell.nix` and ran `nix-shell`.

Unrelated: Unquoted URLs are deprecated.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.10, NixOS, 20.09.20210404.cadb063 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - nixpkgs: `/etc/nixpkgs`
