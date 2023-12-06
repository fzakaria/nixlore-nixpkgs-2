From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clickhouse reduce verbosity
Date: Wed, 06 Dec 2023 19:24:41 +0000
Message-ID: <186667.c1843552161@nixpkgs.nixlore.dev>
In-Reply-To: <186667@nixpkgs.nixlore.dev>
References: <186667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186667#issuecomment-1843552161
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, that's it! I checked nixpkgs-unstable channel's vendored configuration and assumed it was unchanged upstream defaults.

So @sephii did the same thing in 33d2eac2e94297fa8b97a45db64cea350ace2b74, just a few weeks after this PR! Thanks!
