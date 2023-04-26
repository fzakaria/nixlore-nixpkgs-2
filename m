From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fluffychat: 1.10.0 -> 1.11.0, build from source
Date: Wed, 26 Apr 2023 07:36:50 +0000
Message-ID: <228282.rc1177465923@nixpkgs.nixlore.dev>
In-Reply-To: <228282.rc1177455022@nixpkgs.nixlore.dev>
References: <228282@nixpkgs.nixlore.dev> <228282.rc1177455022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228282#discussion_r1177465923
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/package-overrides/default.nix b/pkgs/development/compilers/flutter/package-overrides/default.nix

My reasoning was that the overrides looked more like application derivations than build support logic, so I put them there.
