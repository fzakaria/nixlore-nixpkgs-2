From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] haskellPackages: ghc 8.10.4 -> 8.10.6
Date: Wed, 18 Aug 2021 19:32:58 +0000
Message-ID: <134317.c901375479@nixpkgs.nixlore.dev>
In-Reply-To: <134317@nixpkgs.nixlore.dev>
References: <134317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134317#issuecomment-901375479
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No has been happening for a bit, not sure when exactly it started (I guess we would need to do a bisect). I've been meaning to open an issue asking around how harmless this is, but have been too lazy so far.

Current suspicion is acdcb8566ae560752a8a1ce3aacc617a3da6cdd5, but it's hard to confirm unfortunately.
