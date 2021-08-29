From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: 1.1.0 -> 1.2.0
Date: Sun, 29 Aug 2021 16:41:21 +0000
Message-ID: <132814.c907823954@nixpkgs.nixlore.dev>
In-Reply-To: <132814@nixpkgs.nixlore.dev>
References: <132814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132814#issuecomment-907823954
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work, since the schema is not installed properly.

The culprit (ironically) seems this commit: https://git.sr.ht/~martijnbraam/megapixels/commit/68bba0a8a5a03487def34292c8e3f3a91c65581c
