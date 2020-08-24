From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.librosa: fix required package pooch
Date: Mon, 24 Aug 2020 01:02:52 +0000
Message-ID: <95605.c678853313@nixpkgs.nixlore.dev>
In-Reply-To: <95605@nixpkgs.nixlore.dev>
References: <95605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95605#issuecomment-678853313
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they only guidance is:
```
Make commits of logical units. 
```
but each package in this case i would consider a logical unit

if you did a bump, then a major refactor, I would probably consider that two logical units for a single package.
