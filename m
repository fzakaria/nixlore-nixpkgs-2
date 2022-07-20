From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platforms: use native arch parameters for apple-m1
Date: Wed, 20 Jul 2022 19:00:35 +0000
Message-ID: <166535.c1190644349@nixpkgs.nixlore.dev>
In-Reply-To: <166535@nixpkgs.nixlore.dev>
References: <166535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166535#issuecomment-1190644349
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear whether this is an improvement yet. We'd have to actually run some benchmarks to get a picture. [It might very well cause huge regressions rather than improvements](https://www.phoronix.com/scan.php?page=news_item&px=Linux-5.19-O3-March-Native).

I also haven't found the time to do any builds yet, so I don't even know whether anything builds with this applied.
