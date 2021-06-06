From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlottie: 0.1 -> 0.2
Date: Sun, 06 Jun 2021 16:22:20 +0000
Message-ID: <125942.r676882169@nixpkgs.nixlore.dev>
In-Reply-To: <125942@nixpkgs.nixlore.dev>
References: <125942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125942#pullrequestreview-676882169
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` reveals no new failures, macos 10.15, nixos x86_64

(btw `lottieconverter` fails on macos with `g++: command not found`, so probably just needs the normal fix to substitute `stdenv.cc`)

Reviewed-by: risicle <risicle@users.noreply.github.com>
