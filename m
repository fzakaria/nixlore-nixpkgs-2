From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't discard string context from ContentAddressed derivations
Date: Wed, 04 Oct 2023 22:15:57 +0000
Message-ID: <214044.c1747723427@nixpkgs.nixlore.dev>
In-Reply-To: <214044@nixpkgs.nixlore.dev>
References: <214044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214044#issuecomment-1747723427
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR is still valid with a comment that it can be removed after nix resolves this issue. Otherwise we have to do all kinds of workarounds in nixpkgs to temporarily solve this
