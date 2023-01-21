From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raft-canonical: 0.11.2 -> 0.16.0
Date: Sat, 21 Jan 2023 18:36:10 +0000
Message-ID: <210798.c1399307727@nixpkgs.nixlore.dev>
In-Reply-To: <210798@nixpkgs.nixlore.dev>
References: <210798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210798#issuecomment-1399307727
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One test fails:
> 
> ```
> UvFsCheckDir/doesNotExist                                   [ ERROR ]
> Error: Test marked TODO, but was successful.
> ```

@SuperSandro2000 What system are you building on? This is the check I was trying to guard above.
