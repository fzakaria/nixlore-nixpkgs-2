From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nccl: 2.16.5-1 -> 2.18.3-1
Date: Wed, 23 Aug 2023 03:17:33 +0000
Message-ID: <250888.c1689213241@nixpkgs.nixlore.dev>
In-Reply-To: <250888@nixpkgs.nixlore.dev>
References: <250888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250888#issuecomment-1689213241
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to successfully `nccl-test-suite` with https://github.com/ConnorBaker/nix-cuda-test using this PR.

Currently trying to run `nix-cuda-test` to train the small model I have in that repo.

EDIT: Was able to successfully train the model.
