From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.09] mupdf: 1.17.0 -> 1.18.0, pymupdf: 1.17.6 -> 1.18.0, llpp 32 -> 33, zathura: 0.4.5 -> 0.4.7
Date: Sun, 15 Nov 2020 07:55:48 +0000
Message-ID: <103845.c727530855@nixpkgs.nixlore.dev>
In-Reply-To: <103845@nixpkgs.nixlore.dev>
References: <103845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103845#issuecomment-727530855
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but if there is a regression, then we can use git bisect to locate which change caused it.

From the perspective of a channel user, they shouldn't experience an intermediate commit
