From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CHICKEN docs and updates
Date: Wed, 18 Aug 2021 18:07:57 +0000
Message-ID: <134514.rc691490758@nixpkgs.nixlore.dev>
In-Reply-To: <134514.patch.5bbb538e7261@nixpkgs.nixlore.dev>
References: <134514@nixpkgs.nixlore.dev> <134514.patch.5bbb538e7261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134514#discussion_r691490758
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
> @@ -0,0 +1,42 @@
> +# CHICKEN {#sec-chicken}

I'd say let's make this a scheme section and chicken a subsection of it, then we can add guile later and it's a bit more discoverable (and it's easy to see for users which scheme implementations we have etc.).
