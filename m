From: "jboynyc" <jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.spacy-transformers: 1.1.9 -> 1.2.2
Date: Fri, 10 Feb 2023 16:16:42 +0000
Message-ID: <214555.c1426037339@nixpkgs.nixlore.dev>
In-Reply-To: <214555@nixpkgs.nixlore.dev>
References: <214555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214555#issuecomment-1426037339
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ERROR: Could not find a version that satisfies the requirement spacy-transformers<1.2.0,>=1.1.2 (from en-core-web-trf) (from versions: none)
> ERROR: No matching distribution found for spacy-transformers<1.2.0,>=1.1.2
> error: builder for '/nix/store/ghhci97qfssc9f034lmzihshak0kifn5-python3.10-en_core_web_trf-3.3.0.drv' failed with exit code 1;
> ```
#215176 would solve the issue of language models not building.
