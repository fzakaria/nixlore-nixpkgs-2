From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow callCabal2nix callers to tweak its source filtering
Date: Sat, 30 Mar 2024 20:24:52 +0000
Message-ID: <257730.r1970054683@nixpkgs.nixlore.dev>
In-Reply-To: <257730@nixpkgs.nixlore.dev>
References: <257730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257730#pullrequestreview-1970054683
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the general idea is still sensible even though I kinda wished cabal2nix hadn’t supported this in the first place.

The commit history here feels kinda artificial to me. The steps are very small and do not even eval correctly in between.

Still some docs would be awesome.
