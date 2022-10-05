From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixopsUnstable` does not build on `x86_64-darwin` because of `zfs-user-2.1.5`
Date: Wed, 05 Oct 2022 15:48:19 +0000
Message-ID: <194333.c1268615439@nixpkgs.nixlore.dev>
In-Reply-To: <194333@nixpkgs.nixlore.dev>
References: <194333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194333#issuecomment-1268615439
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do build nixops_unstable in the poetry2nix tests so I think our current overrides are enough, I just want to fix some other non-nixops-related issues first.
