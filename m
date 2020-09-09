From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Wed, 09 Sep 2020 16:16:59 +0000
Message-ID: <97553.c689668117@nixpkgs.nixlore.dev>
In-Reply-To: <97553@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#issuecomment-689668117
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this. @matthiasbeyer do you have anything to comment?

I haven't deeply reviewed this PR yet. But, I'd like to verify that the passwords are handled right. As part of that, I'm waiting for a review at https://github.com/NixOS/nixpkgs/pull/95599 which I see as a dependency for this module's keeping passwords safe.
