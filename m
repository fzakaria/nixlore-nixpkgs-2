From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] allegro: fix build, use texinfo6_5
Date: Tue, 08 Sep 2020 15:51:40 +0000
Message-ID: <97459.c688970140@nixpkgs.nixlore.dev>
In-Reply-To: <97459@nixpkgs.nixlore.dev>
References: <97459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97459#issuecomment-688970140
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is a backport but FYI I found a [patch in Fedora](https://src.fedoraproject.org/rpms/allegro/blob/446341812484b8743df1c7410fc8869c1ce3532b/f/allegro-4.4.3-texinfo-non-utf8-input-fix.patch) that fixes the build issue without needing older texinfo.
