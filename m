From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: After upgrading from 20.03 to 20.09, mysql no longer starts
Date: Mon, 22 Feb 2021 21:58:59 +0000
Message-ID: <100177.c783702735@nixpkgs.nixlore.dev>
In-Reply-To: <100177@nixpkgs.nixlore.dev>
References: <100177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100177#issuecomment-783702735
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change was made for security. I like changes that introduce better security, especially when the release notes tell you exactly what to do before you upgrade to avoid breakage.

In my opinion the only problems here are that you weren't told to read the release notes (ouch...), and the release notes weren't clear enough that they shouldn't be ignored, as some people did.

I'm not sure what other compelling arguments I can make beyond that.
