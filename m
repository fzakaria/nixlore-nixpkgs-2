From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests/plotinus, or NixOS environment variables can not be merged
Date: Wed, 16 Jun 2021 08:40:00 +0000
Message-ID: <122244.c862171007@nixpkgs.nixlore.dev>
In-Reply-To: <122244@nixpkgs.nixlore.dev>
References: <122244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122244#issuecomment-862171007
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I'm not sure what the `filterOverrides` call achieves in that snippet, since that's already done in `lib/modules.nix` (and it was already the case when that call was added)
