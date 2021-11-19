From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenJDK: expose more versions
Date: Fri, 19 Nov 2021 21:06:46 +0000
Message-ID: <143836.c974472671@nixpkgs.nixlore.dev>
In-Reply-To: <143836@nixpkgs.nixlore.dev>
References: <143836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143836#issuecomment-974472671
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 143836` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build:

- nixos-install-tools

  3 packages built:

- javaPackages.openjfx11
- openjfx (javaPackages.openjfx15)
- openjdk16-bootstrap
