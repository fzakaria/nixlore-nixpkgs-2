From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cachecontrol: Fix sandboxed build on Darwin
Date: Wed, 04 Jan 2023 16:35:30 +0000
Message-ID: <188239.c1371156189@nixpkgs.nixlore.dev>
In-Reply-To: <188239@nixpkgs.nixlore.dev>
References: <188239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188239#issuecomment-1371156189
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Not 100% certain, but it may be related to `sandbox = false` on Hydra.
