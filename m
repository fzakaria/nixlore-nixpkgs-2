From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Yarn fetcher
Date: Sun, 19 Sep 2021 16:23:32 +0000
Message-ID: <138233.c922499798@nixpkgs.nixlore.dev>
In-Reply-To: <138233@nixpkgs.nixlore.dev>
References: <138233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138233#issuecomment-922499798
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't say that, my preferred solution is to read from an existing lockfile and re-use these results (such as at least [import-cargo](https://github.com/edolstra/import-cargo) does it).
