From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: don't build shared libraries in static build
Date: Sun, 24 Apr 2022 13:21:40 +0000
Message-ID: <170042.c1107841125@nixpkgs.nixlore.dev>
In-Reply-To: <170042@nixpkgs.nixlore.dev>
References: <170042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170042#issuecomment-1107841125
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set `overrideMalloc` to `true` by default, as suggested. Thanks!
