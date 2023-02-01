From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dontmerge: stdenv: test regression on staging
Date: Wed, 01 Feb 2023 02:26:51 +0000
Message-ID: <213454.r1278333551@nixpkgs.nixlore.dev>
In-Reply-To: <213454@nixpkgs.nixlore.dev>
References: <213454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213454#pullrequestreview-1278333551
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I still don't see https://github.com/NixOS/nixpkgs/pull/206907 anywhere in the commit history of this PR, as [you claimed here](https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1411231385).

As I pointed out, https://github.com/NixOS/nixpkgs/pull/206907 isn't rebased past https://github.com/NixOS/nixpkgs/pull/213185 so there is no way to make a clean comparison without mangling one PR or the other.

That's why we wait for them to once again have a common ancestor.  This will have to happen in order for one of them to merge and the other to be merge-eligible.
