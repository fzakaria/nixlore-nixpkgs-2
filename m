From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelfish: add meta.platforms
Date: Wed, 13 Jan 2021 18:31:42 +0000
Message-ID: <109178.c759637287@nixpkgs.nixlore.dev>
In-Reply-To: <109178@nixpkgs.nixlore.dev>
References: <109178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109178#issuecomment-759637287
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't mean for this change to be so controversial, nor did I mean to attack / argue / etc. with you. I was just going "by the book" as it were -- the Nixpkgs manual specifies, when reviewing new packages, to ensure the platforms are set (granted, it's reasoning is so that Hydra will build it). If you want to remove `meta.platforms`, it should be accompanied by updated documentation.

Thanks all for your input.
