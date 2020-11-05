From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 05 Nov 2020 14:48:56 +0000
Message-ID: <102739.c722425301@nixpkgs.nixlore.dev>
In-Reply-To: <102739@nixpkgs.nixlore.dev>
References: <102739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102739#issuecomment-722425301
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the pip change https://github.com/NixOS/nixpkgs/pull/102739/commits/61a04f735af6a3cdbbb6d2d234fd2dfea934fd18 here without testing python 2.7, and of course there is a regression breaking bootstrapped-pip...

...resolved with https://github.com/NixOS/nixpkgs/pull/102739/commits/c7176d55ac8a801a0368014a3c76c4ebbd5eacaa.
