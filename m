From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams-for-linux: 1.2.8 -> 1.3.2
Date: Tue, 15 Aug 2023 11:04:07 +0000
Message-ID: <249081.r1578351342@nixpkgs.nixlore.dev>
In-Reply-To: <249081@nixpkgs.nixlore.dev>
References: <249081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249081#pullrequestreview-1578351342
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I did some testing and it looks like the `screensharing-wayland-hack-fix.patch` is no longer necessary. Do you think you could remove the file and the `patches = [ ... ]` lines in this PR?

Thanks again!
