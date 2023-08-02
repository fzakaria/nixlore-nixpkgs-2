From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdivsufsort: fix cross-compilation
Date: Wed, 02 Aug 2023 16:11:52 +0000
Message-ID: <246588.c1662504409@nixpkgs.nixlore.dev>
In-Reply-To: <246588@nixpkgs.nixlore.dev>
References: <246588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246588#issuecomment-1662504409
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since google code is dead it should probably use `fetchFromGithub` then. 

Seems like a worthwhile improvement to make this cross compile even if it breaks binary reproducibility.
