From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solana-validator 1.10.35
Date: Tue, 06 Sep 2022 07:19:50 +0000
Message-ID: <189872.c1237754746@nixpkgs.nixlore.dev>
In-Reply-To: <189872@nixpkgs.nixlore.dev>
References: <189872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189872#issuecomment-1237754746
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my understanding, the last time I looked into this, the blocker was that the Solana development tools download binaries for the BPF SDK at runtime, did you manage to build that from source? I don’t see a reference to it in the diff.
