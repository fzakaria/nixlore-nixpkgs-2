From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: use system install & simplify wrapper
Date: Wed, 18 Oct 2023 22:15:18 +0000
Message-ID: <260871.c1769480785@nixpkgs.nixlore.dev>
In-Reply-To: <260871@nixpkgs.nixlore.dev>
References: <260871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260871#issuecomment-1769480785
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current wrapper seems to manage it somehow. I'm not an expert on how TBB works or all of the tradeoffs you're looking at; I just don't like seeing this thing that I care about regress in order to fix things of dubious relevance to me.
