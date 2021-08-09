From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.composer does not pick up php.withExtensions
Date: Mon, 09 Aug 2021 17:16:14 +0000
Message-ID: <132972.c895396851@nixpkgs.nixlore.dev>
In-Reply-To: <132972@nixpkgs.nixlore.dev>
References: <132972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132972#issuecomment-895396851
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I think it is a nice way to distinguish that the package isn't `php`, but a custom variant of it. You'll see it here and there in the nix community.

You'd have to ask a **real** functional programmer why they use it, though. I suspect it has to do with their fondness of [mathematics](https://en.wikipedia.org/wiki/Prime_(symbol)) :smile:
