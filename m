From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librsvg: fix cross
Date: Sun, 19 Sep 2021 23:13:57 +0000
Message-ID: <136231.r758195547@nixpkgs.nixlore.dev>
In-Reply-To: <136231@nixpkgs.nixlore.dev>
References: <136231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136231#pullrequestreview-758195547
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, except for one comment I left.

<s>Note that I'm building this currently, but I have some other packages in the queue so it might take a while.</s>

Fixing the comment I described fixes the build, but otherwise it fails (because the cache file can't be found).

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
