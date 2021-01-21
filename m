From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Thu, 21 Jan 2021 21:49:45 +0000
Message-ID: <106984.c764963717@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-764963717
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, there seem to be some patches to use clang from nixpkgs
https://github.com/divanorama/nixpkgs/blob/bazel_4/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix#L386
https://github.com/divanorama/nixpkgs/blob/bazel_4/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix#L397
and it seems that they should still be applicable
