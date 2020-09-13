From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: 0.10.0 -> 0.10.1
Date: Sun, 13 Sep 2020 03:17:23 +0000
Message-ID: <97860.c691601392@nixpkgs.nixlore.dev>
In-Reply-To: <97860@nixpkgs.nixlore.dev>
References: <97860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97860#issuecomment-691601392
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it still doesn't build on aarch64 so I put back the platforms part.

I did a PR to fix it once https://github.com/NixOS/nixpkgs/pull/88616 but I gave up because of lack of interest. Feel free to reimplement it.
