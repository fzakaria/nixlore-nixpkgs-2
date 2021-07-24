From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jc: 1.14.4 -> 1.16.0
Date: Sat, 24 Jul 2021 20:34:09 +0000
Message-ID: <131166.c886108289@nixpkgs.nixlore.dev>
In-Reply-To: <131166@nixpkgs.nixlore.dev>
References: <131166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131166#issuecomment-886108289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to change by
> 
>     1. changing `/etc/localtime` link to America/Los_Angeles
> 
>     2. using `datetimectl set-timezone America/Los_Angeles`
> 
> 
> Both, did not work and I don't have any ideas to change timezone temporarily.
> So disabled it. cry

Did you try setting TZ=America/Los_Angeles ?
