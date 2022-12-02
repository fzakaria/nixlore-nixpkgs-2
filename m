From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add context to the "option does not exist" error
Date: Fri, 02 Dec 2022 15:27:58 +0000
Message-ID: <204086.c1335421088@nixpkgs.nixlore.dev>
In-Reply-To: <204086@nixpkgs.nixlore.dev>
References: <204086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204086#issuecomment-1335421088
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's really unfortunate how the most useful traces added with `addErrorContext` are almost invisible in Nix's trace output :cry:
