From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.python3Packages.cffi passes -I${buildPackages.python}/include to gcc
Date: Thu, 01 Sep 2022 04:05:31 +0000
Message-ID: <186525.c1233711253@nixpkgs.nixlore.dev>
In-Reply-To: <186525@nixpkgs.nixlore.dev>
References: <186525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186525#issuecomment-1233711253
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes!  Cherry-picking that commit fixes this issue!  Thank you @lopsided98!
