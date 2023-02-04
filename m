From: "mateodd25" <mateodd25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] swww: init at 0.7.2
Date: Sat, 04 Feb 2023 16:45:25 +0000
Message-ID: <202280.c1416797645@nixpkgs.nixlore.dev>
In-Reply-To: <202280@nixpkgs.nixlore.dev>
References: <202280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202280#issuecomment-1416797645
X-GitHub-Login: mateodd25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some more whitespace would be nice.
> 
Done.
> The version in the tag is also mismatched with the release version.
> 
> ```
> ./result/bin/swww --version
> swww 0.6.0
> ```
> 
> [Horus645/swww@d2f3570#comments](https://github.com/Horus645/swww/commit/d2f3570aa41707924abd4c0084850351580a21db#comments)

This should be fixed with release v0.7.1 (which, according to @Horus645, should be fairly soon). Should I wait for it or change the version to v0.6.0 and use the commit hash for rev?
