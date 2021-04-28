From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 28 Apr 2021 04:12:55 +0000
Message-ID: <117881.c828129393@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-828129393
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela: Since edits do – annoyingly – not go out via e-mail. The `Artifacts` failure is what we need a Pkg.jl patch to resolve and the `Sockets` one is related to your OS setup, no need to worry too much about either of them. In fact, `Sockets` fail on the official Julia GPU development box even.
