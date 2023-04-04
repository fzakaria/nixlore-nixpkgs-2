From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: enabled LZMA compression support
Date: Tue, 04 Apr 2023 17:40:37 +0000
Message-ID: <224413.r1371477724@nixpkgs.nixlore.dev>
In-Reply-To: <224413@nixpkgs.nixlore.dev>
References: <224413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224413#pullrequestreview-1371477724
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff looks good, but the commit message (and pull request title) say `squafshTools` instead of `squashfsTools`, could you fix this?

Also I have #221855 waiting to merged, I think it would make sense to merge them around the same time so we can avoid a round of rebuilds. I’m not sure whether to target staging or not any more now.

Reviewed-by: ruuda <ruuda@users.noreply.github.com>
