From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openssl_1_1: use less
Date: Sun, 23 Oct 2022 21:58:13 +0000
Message-ID: <196906.c1288210036@nixpkgs.nixlore.dev>
In-Reply-To: <196906@nixpkgs.nixlore.dev>
References: <196906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196906#issuecomment-1288210036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified the python change exemplary with ``nix build .#python3.pkgs.uamqp .#python3.pkgs.cryptography .#python3.pkgs.m2crypto`` which all succeeded.
