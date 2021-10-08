From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ponyc: 0.42.0 -> 0.44.0, pony-corral: 0.5.3 -> 0.5.4, pony-stable: removal
Date: Fri, 08 Oct 2021 21:14:28 +0000
Message-ID: <140189.c939119552@nixpkgs.nixlore.dev>
In-Reply-To: <140189@nixpkgs.nixlore.dev>
References: <140189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140189#issuecomment-939119552
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All three changes in the PR.  They need to be grouped together because corral will not build against the previous version and the new version of corral won't compile against the older ponyc.
