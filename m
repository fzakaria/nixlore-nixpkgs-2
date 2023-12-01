From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Fri, 01 Dec 2023 15:04:37 +0000
Message-ID: <256324.c1836271885@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1836271885
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ConnorBaker do you want me to test that on the Jetson, or does your log of `nix-cuda-test` is already run there?

I'm running `nixpkgs-review` for these, which doesn't include `nix-cuda-test`. Would you mind verifying and posting here whether `nix-cuda-test` works on the Jetson when based on this PR?
