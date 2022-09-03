From: "axgfn" <axgfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonadctl: 0.17.0 -> 0.17.1
Date: Sat, 03 Sep 2022 22:43:36 +0000
Message-ID: <189648.r1095563398@nixpkgs.nixlore.dev>
In-Reply-To: <189648@nixpkgs.nixlore.dev>
References: <189648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189648#pullrequestreview-1095563398
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This release contains a change which allows the nix package to share its version number and source with the xmonad-contrib package. It would eliminate the need for bump commits like this one. I plan on submitting a PR for that soon, so I think this commit should not be merged.
