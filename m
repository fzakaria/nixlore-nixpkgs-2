From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gossip: init at unstable-2023-09-07 WIP
Date: Fri, 08 Sep 2023 09:32:39 +0000
Message-ID: <253717.c1711369514@nixpkgs.nixlore.dev>
In-Reply-To: <253717@nixpkgs.nixlore.dev>
References: <253717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253717#issuecomment-1711369514
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I reported the build failure upstream in https://github.com/mikedilger/gossip/issues/489~~ The failure is not because of broken code upstream... which is what I initially thought of.

~~Also... why was the `Cargo.lock` file committed here? Upstream has the lockfile committed in their repository, so there should be no need to commit it here, is there?~~ I see now.
