From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: valgrind reports `Unknown option: --leak-check=full` even though no such option is being used
Date: Wed, 30 Nov 2022 17:04:21 +0000
Message-ID: <203756.c1332474454@nixpkgs.nixlore.dev>
In-Reply-To: <203756@nixpkgs.nixlore.dev>
References: <203756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203756#issuecomment-1332474454
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce this on unstable, do you have some global options set somewhere? (See https://valgrind.org/docs/manual/manual-core.html#manual-core.defopts)
