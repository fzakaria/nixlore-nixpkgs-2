From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv.mkDerivation: Reject MD5 in outputHash
Date: Wed, 25 Oct 2023 22:49:26 +0000
Message-ID: <255150.c1780163313@nixpkgs.nixlore.dev>
In-Reply-To: <255150@nixpkgs.nixlore.dev>
References: <255150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255150#issuecomment-1780163313
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

P.S. : since this is technically a breaking change to `mkDerivation` (albeit one which doesn't affect anything within nixpkgs), I guess this should either be merged before freeze on the 30th, or go into the next release?
