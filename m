From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix neovim.override
Date: Sat, 29 May 2021 07:59:16 +0000
Message-ID: <124785.c850791297@nixpkgs.nixlore.dev>
In-Reply-To: <124785@nixpkgs.nixlore.dev>
References: <124785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124785#issuecomment-850791297
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this and it does not fix it for me. I use just the `neovim` package without overriding which I expect to not add a `-u <config file>` option to the wrapper and just use my neovim config in the standard directories.
