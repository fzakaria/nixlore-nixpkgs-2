From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd: fails to start
Date: Wed, 28 Apr 2021 22:07:31 +0000
Message-ID: <121088.c828812541@nixpkgs.nixlore.dev>
In-Reply-To: <121088@nixpkgs.nixlore.dev>
References: <121088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121088#issuecomment-828812541
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was merged recently: https://github.com/NixOS/nixpkgs/pull/97440

cc: @peterhoeg 

if this is the cause, we should consider a revert if we can't fix it quickly, this is potentially extremely bad.
