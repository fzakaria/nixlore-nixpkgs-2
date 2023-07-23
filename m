From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] saber: init at 0.3.15
Date: Sun, 23 Jul 2023 09:36:24 +0000
Message-ID: <201075.c1646793720@nixpkgs.nixlore.dev>
In-Reply-To: <201075@nixpkgs.nixlore.dev>
References: <201075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201075#issuecomment-1646793720
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

attribute 'mkFlutterApp' missing

       at /nix/store/sgrg7di80hh58rbb997gcd45cqgw9ifw-source/nixpkgs-overlays/pkgs/applications/graphics/saber/default.nix:7:1:

            6|
            7| flutter.mkFlutterApp rec {
             | ^
            8|   pname = "saber";
(use '--show-trace' to show detailed location information)
