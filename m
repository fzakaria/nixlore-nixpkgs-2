From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter: 3.7.12 -> 3.10.0
Date: Thu, 11 May 2023 18:26:56 +0000
Message-ID: <231319.rc1191546927@nixpkgs.nixlore.dev>
In-Reply-To: <231319.patch.6af167f231e0@nixpkgs.nixlore.dev>
References: <231319@nixpkgs.nixlore.dev> <231319.patch.6af167f231e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231319#discussion_r1191546927
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix

We can remove flutter2 since https://github.com/NixOS/nixpkgs/pull/229163 has been merged.

Of course it is fine to do in another pr, but if you have time, would be good not to forget.
