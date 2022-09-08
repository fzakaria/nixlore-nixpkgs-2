From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydrus: 497 -> 500
Date: Thu, 08 Sep 2022 14:54:31 +0000
Message-ID: <190204.c1240831277@nixpkgs.nixlore.dev>
In-Reply-To: <190204@nixpkgs.nixlore.dev>
References: <190204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190204#issuecomment-1240831277
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with changing the dependency to `^1.0.1` and it works fine. Let's patch it here and I'll work on trying to get it integrated upstream. There's some other dependency issues that I'm trying to figure out (Python packaging is :vomiting_face:)
