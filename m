From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix another hash invalidator in fetcher
Date: Fri, 15 Sep 2023 23:41:06 +0000
Message-ID: <255338.c1722033138@nixpkgs.nixlore.dev>
In-Reply-To: <255338@nixpkgs.nixlore.dev>
References: <255338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255338#issuecomment-1722033138
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's truly awful. There isn't really a good way to make Bazel reproducible, which is very funny to me.
