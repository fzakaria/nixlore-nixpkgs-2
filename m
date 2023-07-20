From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsar: 1.104.0 -> 1.107.1
Date: Thu, 20 Jul 2023 21:03:21 +0000
Message-ID: <244568.r1540087118@nixpkgs.nixlore.dev>
In-Reply-To: <244568@nixpkgs.nixlore.dev>
References: <244568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244568#pullrequestreview-1540087118
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not a proper backport.

1. you are targetting the wrong branch
2. you forgot to update the sources.
3. you did not cherry pick. See https://github.com/nixos/nixpkgs/pull/243972 as original PR to backport
