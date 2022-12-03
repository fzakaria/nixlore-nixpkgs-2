From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Sat, 03 Dec 2022 19:22:40 +0000
Message-ID: <204303.c1336223159@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1336223159
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some magic going on with `__spliced` that's not obvious to me. Given that, it sounds hard to teach to contributors, so how do we prohibit this pattern?
