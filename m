From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: add a patch to fix emacs easypg
Date: Sat, 05 Aug 2023 14:49:28 +0000
Message-ID: <245479.c1666525477@nixpkgs.nixlore.dev>
In-Reply-To: <245479@nixpkgs.nixlore.dev>
References: <245479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245479#issuecomment-1666525477
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. The logs are not very conclusive. During the tests, building `aws-cdk-cpp` fails, but the error is not in the logs (it could be retreived by `'nix log /nix/store/2chagxkzpf7bc0d25mjng3sn6gs0bj9z-aws-sdk-cpp-1.11.118.drv').
