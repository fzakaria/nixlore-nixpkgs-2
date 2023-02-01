From: "sebkur" <sebkur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briar-desktop: 0.3.1-beta -> 0.4.0-beta
Date: Wed, 01 Feb 2023 16:29:09 +0000
Message-ID: <213878.c1412350167@nixpkgs.nixlore.dev>
In-Reply-To: <213878@nixpkgs.nixlore.dev>
References: <213878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213878#issuecomment-1412350167
X-GitHub-Login: sebkur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're working on arm64 support. Generally it's already working but we're not yet publishing separate `.jar` files for arm yet. So for the moment marking as `x86_64-linux-only` should be fine.
