From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] allegro: fix build, use texinfo6_5
Date: Tue, 08 Sep 2020 15:43:14 +0000
Message-ID: <97459.c688964602@nixpkgs.nixlore.dev>
In-Reply-To: <97459@nixpkgs.nixlore.dev>
References: <97459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97459#issuecomment-688964602
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of these are broken currently, and they are also marked broken... not sure why they are in "failed builds":
```
https://github.com/NixOS/nixpkgs/pull/97459
2 packages failed to build:
fakenes liquidwar5

8 packages built:
allegro atanks cgui dumb garden-of-coloured-lights lutris lutris-free racer
```
