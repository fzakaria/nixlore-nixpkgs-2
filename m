From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.10.0 -> 0.11.0
Date: Tue, 09 Jun 2020 01:50:43 +0000
Message-ID: <89863.c640979881@nixpkgs.nixlore.dev>
In-Reply-To: <89863@nixpkgs.nixlore.dev>
References: <89863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89863#issuecomment-640979881
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/crystal-lang - we cannot just do this in isolation as it drops compatibility with crystal < 0.34 so we need to introduce 0.10 and 0.11 side by side.
