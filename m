From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flex: use fetchurl instead of fetchpatch to avoid extra depends
Date: Sun, 28 Nov 2021 14:11:39 +0000
Message-ID: <147678.c981092397@nixpkgs.nixlore.dev>
In-Reply-To: <147678@nixpkgs.nixlore.dev>
References: <147678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147678#issuecomment-981092397
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strong opinion on whether this is good or not. But it's probably wise to add a comment explaining why fetchpatch is not used here.
