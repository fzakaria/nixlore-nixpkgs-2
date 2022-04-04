From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 112: kate-21.08.3: 1 advisory [7.8]
Date: Mon, 04 Apr 2022 19:24:38 +0000
Message-ID: <166657.c1087927536@nixpkgs.nixlore.dev>
In-Reply-To: <166657@nixpkgs.nixlore.dev>
References: <166657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166657#issuecomment-1087927536
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have investigated this in detail. Unfortunately, upstream is not providing patches for our version of Kate. I will have to investigate updating to Kate 21.12.2 on the release branch, which may not be possible.
