From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: fix build
Date: Thu, 10 Sep 2020 13:39:07 +0000
Message-ID: <97649.c690295384@nixpkgs.nixlore.dev>
In-Reply-To: <97649@nixpkgs.nixlore.dev>
References: <97649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97649#issuecomment-690295384
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If memory serves correct @thoughtpolice and @relrod don't maintain this package anymore and should probably be removed from that list. I believe @symphorien maintains `nagios` on NixOS now. @immae if you use `nagios` on NixOS would you be interested in maintaining, or is this just for ZHF?

@aanderse I did the fix in context of ZHF. I’m not strictly a user of nagios but I’m a user of naemon which is a fork of it, so I can maintain it in parallel to naemon (I’m following the development of both anyway). I added myself to the maintainer’s list
