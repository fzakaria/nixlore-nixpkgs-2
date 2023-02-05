From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fastapi: mark broken for python 3.11
Date: Sun, 05 Feb 2023 23:13:14 +0000
Message-ID: <214766.c1418292199@nixpkgs.nixlore.dev>
In-Reply-To: <214766@nixpkgs.nixlore.dev>
References: <214766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214766#issuecomment-1418292199
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fastapi should support python311 since 0.86.0, can we fix it.
> We are already on 0.88, the issue is from elsewhere.

I'd be happy to just mark broken. As I'm not a python programmer. And I have no solution in mind.
I'm sure an experienced python programmer can fix it and remove the broken mark.
My goal in marking broken is to avoid false positives in downstream builds and save build resources.
