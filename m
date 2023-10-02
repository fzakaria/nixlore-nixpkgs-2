From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Mon, 02 Oct 2023 21:12:58 +0000
Message-ID: <258341.c1743774487@nixpkgs.nixlore.dev>
In-Reply-To: <258341@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#issuecomment-1743774487
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was trying to package this from source but they don't commit the lockfiles (`package.lock`) :/ .
> 
> You can still package it by creating your own lock files. (Though I'd file an upstream issue and see if they'd add them)

I just sent a PR fixing that  https://github.com/usebruno/bruno/pull/293
