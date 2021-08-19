From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CHICKEN docs and updates
Date: Thu, 19 Aug 2021 19:56:20 +0000
Message-ID: <134514.rc692441649@nixpkgs.nixlore.dev>
In-Reply-To: <134514.rc691490758@nixpkgs.nixlore.dev>
References: <134514@nixpkgs.nixlore.dev> <134514.rc691490758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134514#discussion_r692441649
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
> @@ -0,0 +1,42 @@
> +# CHICKEN {#sec-chicken}

I still feel like that can be done later, when a Guile or Racket or etc. section is written. In particular, I don't think that it's a great idea to group languages based on linguistic or PLT similarity instead of toolchain similarity; at least when I'm in this section of the docs, it's usually in order to figure out how to do something relatively specific but well-documented in generic terms, and I want to instruct a specific toolchain in a specific way.
