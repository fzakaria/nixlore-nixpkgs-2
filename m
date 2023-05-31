From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix sqlite logging
Date: Wed, 31 May 2023 10:00:50 +0000
Message-ID: <234814.r1452701204@nixpkgs.nixlore.dev>
In-Reply-To: <234814@nixpkgs.nixlore.dev>
References: <234814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234814#pullrequestreview-1452701204
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm fine to ship this since it fixes a real issue, but I am curious if there is a better way to handle this because Yarn install *should* be building node-sqlite for us

I may fiddle with it later to understand what's missing, but that should not block this PR

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
