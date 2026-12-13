From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpaper: 2.2.8 -> 2.3.0
Date: Sun, 13 Dec 2026 04:37:09 +0000
Message-ID: <560879.r6317737194@nixpkgs.nixlore.dev>
In-Reply-To: <560879@nixpkgs.nixlore.dev>
References: <560879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560879#pullrequestreview-6317737194
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

small diff, builds fine, some of the direct deps build fine. kinda hard to tell what removing this deprecated utility will have wrt impact, but not sure there's much we can do about it in advance other than react to any breakage if there is any.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
