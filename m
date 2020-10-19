From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-lib: Create flipped version of haskell-lib
Date: Mon, 19 Oct 2020 11:18:16 +0000
Message-ID: <100732.c712081736@nixpkgs.nixlore.dev>
In-Reply-To: <100732@nixpkgs.nixlore.dev>
References: <100732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100732#issuecomment-712081736
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since all our files in Nixpkgs are pretty much committed to the original "unflipped" version

Why, I don't think it should be hard to change this? (Not that I'm advocating for any change in nixpkgs).

> where are those flipped variants supposed to be used?

In the code of people who might otherwise use `haskell.lib` (for example the people who posted here https://github.com/NixOS/nixpkgs/issues/37177).
