From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Wed, 26 May 2021 00:30:01 +0000
Message-ID: <124372.c848370343@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-848370343
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> 
> The fix in #124237 looks completely unrelated.
> 
> 

Why do you think so. If the sandbox gets broken it would make sense it can't find /bin/sh anymore
