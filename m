From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnupg: 2.3.7 -> 2.4.0
Date: Sat, 24 Dec 2022 22:27:18 +0000
Message-ID: <207071.c1364590776@nixpkgs.nixlore.dev>
In-Reply-To: <207071@nixpkgs.nixlore.dev>
References: <207071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207071#issuecomment-1364590776
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [GnuPG 2.4.0 release announcement](https://lists.gnupg.org/pipermail/gnupg-announce/2022q4/000477.html) _"Version 2.2 is our LTS (long term support) version and guaranteed to be maintained at least until the end of 2024"_ and _"Version 2.4 is the current stable version with a lot of new features compared to 2.2"_.

With that in mind it might make "more" sense for nixpkgs to replace gnupg 2.3 with 2.4 and provide gnupg 2.2 alongside of 2.4.

Curios what other think about that reasoning.
