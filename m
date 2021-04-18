From: "mjsir911" <mjsir911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package php-with-extensions-7.3.25 be without phpize,and no php-dev package
Date: Sun, 18 Apr 2021 17:05:00 +0000
Message-ID: <110826.c822024587@nixpkgs.nixlore.dev>
In-Reply-To: <110826@nixpkgs.nixlore.dev>
References: <110826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110826#issuecomment-822024587
X-GitHub-Login: mjsir911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @jcleng, this seems like a reasonable short-term fix.

I *would* like to help push forward the php stuff in nixos though as it seems the capabilities don't support some uses that we want :)

@etu & @talyz, is it reasonable to expect this stuff to work with the shipped php stuff? I'm willing to take a jab at a solution, but I've been stumbling around so far not really knowing where to go. What was the original intention of separating out `dev` from `out`?
