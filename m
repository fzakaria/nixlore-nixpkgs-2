From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd.compat: Fix cross compilation
Date: Sat, 04 Sep 2021 00:18:22 +0000
Message-ID: <136437.c912873223@nixpkgs.nixlore.dev>
In-Reply-To: <136437@nixpkgs.nixlore.dev>
References: <136437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136437#issuecomment-912873223
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works great, thank you!

I don't know anything about netbsd's build system but the changes look good to me. Looks like there are a lot of rebuilds on darwin, happy to run some tests if anything in particular needs a closer look.
