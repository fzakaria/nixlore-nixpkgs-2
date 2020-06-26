From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: fix error of gvim when guiSupport = false
Date: Fri, 26 Jun 2020 14:41:11 +0000
Message-ID: <91150.c650215600@nixpkgs.nixlore.dev>
In-Reply-To: <91150@nixpkgs.nixlore.dev>
References: <91150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91150#issuecomment-650215600
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you experience this error as well?

Yeah, though I (locally) patched nixpkgs last week to work around it so my system wouldn't break. It wasn't until yesterday that I had a chance to check to see if there were any PRs/issues addressing it.

I haven't had a chance to test aec4992 yet but looks like it should fix the problem!
