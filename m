From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.pathos: 0.3.0 -> 0.3.1, python311Packages.dill: 0.3.6 -> 0.3.7
Date: Sun, 27 Aug 2023 02:26:12 +0000
Message-ID: <251584.c1694551501@nixpkgs.nixlore.dev>
In-Reply-To: <251584@nixpkgs.nixlore.dev>
References: <251584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251584#issuecomment-1694551501
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Packages.datasets` needs its version constraint on `dill` to be relaxed to allow v0.3.7. I seem to remember last time I tried this there were some test errors, but I am sorry I do not remember more details at the moment.
