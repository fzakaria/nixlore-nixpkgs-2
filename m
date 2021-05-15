From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Sat, 15 May 2021 02:18:22 +0000
Message-ID: <122374.c841585252@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-841585252
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ydlr One tiny thing I forgot to mention. We should probably squash this into meaningful commits.
One proposition could be 2 commits with
- restore buildMix
- remove bootstrap script
You've worked hard enough on this PR, so if you prefer I can just squash the commits into one when I merge.
