From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK31: 3.1.3 -> 3.1.4 + python3Packages.wxpython_4_1: init at 4.1.0
Date: Thu, 01 Oct 2020 23:54:19 +0000
Message-ID: <98951.r500789896@nixpkgs.nixlore.dev>
In-Reply-To: <98951@nixpkgs.nixlore.dev>
References: <98951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98951#pullrequestreview-500789896
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you can get pwsafe to build, i will merge this. Looks like upstream doesn't support it yet, so you may have to do some overriding for that package.

I would just feel bad for pwsafe users to have their tool broken

cc @c0bw3b  @pjones
