From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesctl: 3.2.1 -> 3.3.0
Date: Wed, 11 Oct 2023 04:32:22 +0000
Message-ID: <260317.c1756768876@nixpkgs.nixlore.dev>
In-Reply-To: <260317@nixpkgs.nixlore.dev>
References: <260317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260317#issuecomment-1756768876
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 260317` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- limesctl

this failed due to `error: unable to download 'https://nix-community.cachix.org/gi5ycsgiwj2mxf8s77m8cmgx374i5jrl.narinfo': SSL connect error (35)`
