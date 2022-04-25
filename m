From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfuse: Fix fallout from #139480
Date: Mon, 25 Apr 2022 04:54:28 +0000
Message-ID: <170193.c1108077133@nixpkgs.nixlore.dev>
In-Reply-To: <170193@nixpkgs.nixlore.dev>
References: <170193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170193#issuecomment-1108077133
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't like the fact that ofborg is responsible for evals instead of Github Actions which should have far lower latency.
This workflow has far too much latency.
