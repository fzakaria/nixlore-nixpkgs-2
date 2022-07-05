From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel-watcher: 0.14.0 -> 0.17.0 & fix on Darwin
Date: Tue, 05 Jul 2022 18:56:50 +0000
Message-ID: <180251.c1175396881@nixpkgs.nixlore.dev>
In-Reply-To: <180251@nixpkgs.nixlore.dev>
References: <180251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180251#issuecomment-1175396881
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 180251` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- bazel-watcher

 There's a hash mismatch for the fixed-output derivation on x86_64-linux. I'll look into this...
