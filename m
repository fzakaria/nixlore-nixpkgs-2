From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add multiple versions
Date: Thu, 02 Feb 2023 13:06:42 +0000
Message-ID: <214026.c1413715485@nixpkgs.nixlore.dev>
In-Reply-To: <214026@nixpkgs.nixlore.dev>
References: <214026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214026#issuecomment-1413715485
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think this could be backported to 22.11? To ease migration from 22.05...

Back-porting is always possible, with fixes - if necessary.
Feel free to make a PR back-porting to 22.11 and 22.05.

> Otherwise I can just overlay them, and the problem will be fixed for at least 23.05 onward.

Up to you.

--

Personally, I'd rather spend time moving things forward than backwards.
