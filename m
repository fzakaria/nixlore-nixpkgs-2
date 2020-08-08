From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] saga: 7.6.3 -> 7.7.0
Date: Sat, 08 Aug 2020 13:10:15 +0000
Message-ID: <94619.c670927444@nixpkgs.nixlore.dev>
In-Reply-To: <94619@nixpkgs.nixlore.dev>
References: <94619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94619#issuecomment-670927444
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @7c6f434c, I forgot to tick in my head comment that saga should be totally functional. I have also tested all reverse deps of `libsvm` and `dxflib` which I touched (most of them are marked as broken).
