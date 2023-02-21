From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torch-bin, torchaudio-bin: Support aarch64-linux
Date: Tue, 21 Feb 2023 19:08:44 +0000
Message-ID: <217497.c1438966751@nixpkgs.nixlore.dev>
In-Reply-To: <217497@nixpkgs.nixlore.dev>
References: <217497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217497#issuecomment-1438966751
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217497` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

Error is unrelated and was caused by the AWS EC2 instance.

  1 package failed to build:

- ~~tts: https://gist.github.com/ConnorBaker/05419b25ef6d24ab30c3b583031d4eb7~~ unrelated error

  2 packages built:

- python310Packages.torchaudio-bin
- python310Packages.trainer
