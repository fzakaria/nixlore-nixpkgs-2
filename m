From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.19.2+k3s1 -> 1.19.4+k3s2
Date: Wed, 09 Dec 2020 08:06:29 +0000
Message-ID: <106423.c741605927@nixpkgs.nixlore.dev>
In-Reply-To: <106423@nixpkgs.nixlore.dev>
References: <106423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106423#issuecomment-741605927
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixos/tests/k3s.nix` fails on this pr, but it also fails in the same way on master. It passes again on this PR if I merge in https://github.com/NixOS/nixpkgs/pull/101739 too
