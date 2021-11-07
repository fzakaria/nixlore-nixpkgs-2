From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix ceph library path
Date: Sun, 07 Nov 2021 14:28:08 +0000
Message-ID: <144961.r799546793@nixpkgs.nixlore.dev>
In-Reply-To: <144961@nixpkgs.nixlore.dev>
References: <144961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144961#pullrequestreview-799546793
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think lib.getDev would be perfectly suited for this use case in case the ceph package changes in the future
