From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.47.0 -> 1.48.0
Date: Fri, 05 Aug 2022 22:23:52 +0000
Message-ID: <182157.c1207046137@nixpkgs.nixlore.dev>
In-Reply-To: <182157@nixpkgs.nixlore.dev>
References: <182157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182157#issuecomment-1207046137
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> arrow-cpp has around 500 reverse dependencies of its own, so a "single failure" isn't really a single failure.

Agreed, if a PR targets master it shouldn't break any downstream packages. That should be uncontroversial.
