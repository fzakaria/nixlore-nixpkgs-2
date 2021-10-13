From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.faker: 8.8.2 -> 9.3.1
Date: Wed, 13 Oct 2021 03:09:09 +0000
Message-ID: <141436.c941874227@nixpkgs.nixlore.dev>
In-Reply-To: <141436@nixpkgs.nixlore.dev>
References: <141436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141436#issuecomment-941874227
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the python-unstable branch I believe. Based on previous matrix-nio bumps, that package causes under 10 rebuilds so you can split up this PR and send matrix-nio directly to master if you'd like to get it in faster.
