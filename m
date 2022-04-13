From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: 0.3.5 -> 0.3.6
Date: Wed, 13 Apr 2022 18:56:20 +0000
Message-ID: <168452.c1098379782@nixpkgs.nixlore.dev>
In-Reply-To: <168452@nixpkgs.nixlore.dev>
References: <168452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168452#issuecomment-1098379782
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dm-haiku and its reverse transitive dependencies (all failing packages) were already broken and should be fixed by https://github.com/NixOS/nixpkgs/pull/168325. I'll go ahead and merge tomorrow unless anyone objects.

@SomeoneSerge FWIW this version of JAX is building fine for me... maybe this one works?
