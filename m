From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.3 -> 1.7.4
Date: Wed, 22 Feb 2023 20:29:41 +0000
Message-ID: <216795.c1440756494@nixpkgs.nixlore.dev>
In-Reply-To: <216795@nixpkgs.nixlore.dev>
References: <216795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216795#issuecomment-1440756494
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi - is disabledTests incorrect here? It look like the errant tests are still running. What should I be using? There is one less failure in this case, but that's due to some randomness with the threading on ofborg's end I think.
