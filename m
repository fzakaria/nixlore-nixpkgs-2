From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Fri, 21 Aug 2020 06:18:17 +0000
Message-ID: <95880.c678063128@nixpkgs.nixlore.dev>
In-Reply-To: <95880@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#issuecomment-678063128
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

The RFC this PR follows: https://github.com/NixOS/rfcs/pull/42
The idea is to only support essential options an upstream program provides, the other options can be set in an easy to use attribute set.
