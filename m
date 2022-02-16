From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ntopng: bump, use a separate user and redis instance
Date: Wed, 16 Feb 2022 17:53:13 +0000
Message-ID: <159538.c1041933641@nixpkgs.nixlore.dev>
In-Reply-To: <159538@nixpkgs.nixlore.dev>
References: <159538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159538#issuecomment-1041933641
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reported this issue to upstream: https://github.com/ntop/ntopng/commit/0aa580e1a45f248fffe6d11729ce40571f08e187, and patch is already available.

Overall this PR updates ntopng and creates a separate user for ntopng and separate Redis instance.
