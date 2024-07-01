From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Improve overlays section
Date: Mon, 01 Jul 2024 16:46:18 +0000
Message-ID: <255132.r2151814424@nixpkgs.nixlore.dev>
In-Reply-To: <255132@nixpkgs.nixlore.dev>
References: <255132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255132#pullrequestreview-2151814424
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest to call the arguments

`final` and `prev` (`super` is a new term, if you know lib.fix already)

`final` is also often used in fixed point functions and kind of self explaining if you are familiar with that concept alread.

`prev` is also kind of self explaining, since the word stems from `previous`.
