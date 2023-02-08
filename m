From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.26.10 -> 6.28.06
Date: Wed, 08 Feb 2023 19:32:22 +0000
Message-ID: <215187.c1423135086@nixpkgs.nixlore.dev>
In-Reply-To: <215187@nixpkgs.nixlore.dev>
References: <215187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215187#issuecomment-1423135086
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting some messages about missing clang targets. Maybe its a hint that we need `-Dbuiltin_clang=OFF`...
