From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Mon, 30 Nov 2020 01:46:23 +0000
Message-ID: <98541.c735500002@nixpkgs.nixlore.dev>
In-Reply-To: <98541@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#issuecomment-735500002
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @angerman Ahh, right, it's some sort of limitation in Apple's own sandboxing mechanism. Now I remember :)

I think it's more like: `nix` could be smarter about this. I believe @LnL7 had some ideas for this. But memory is fuzzy.
