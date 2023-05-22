From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] util-linux: 2.38.1 -> 2.39, add darwin support
Date: Mon, 22 May 2023 18:30:06 +0000
Message-ID: <232713.c1557701570@nixpkgs.nixlore.dev>
In-Reply-To: <232713@nixpkgs.nixlore.dev>
References: <232713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232713#issuecomment-1557701570
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. `nixpkgs-review` 2.9.1 actually has a bug that reports false negatives, which has been fixed in https://github.com/Mic92/nixpkgs-review/commit/1e67afb01e3a16bba617c3bb14752797c730a450, so the number of failures isn't surprising.
