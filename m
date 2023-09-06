From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.4.4 -> 2.0.0
Date: Wed, 06 Sep 2023 20:37:36 +0000
Message-ID: <253687.c1709077164@nixpkgs.nixlore.dev>
In-Reply-To: <253687@nixpkgs.nixlore.dev>
References: <253687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253687#issuecomment-1709077164
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @dotlambda you can see how to fix `nixosTests.plausible` here #229201
> 
> Doesn't work. What's the exact change I should make?

this is the last missing piece
https://github.com/NixOS/nixpkgs/pull/229201/files#r1317803817

if you want i can prepare you a diff against this PR
