From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black: Disable failing tests on Darwin
Date: Sat, 11 Sep 2021 01:51:11 +0000
Message-ID: <130785.c917317247@nixpkgs.nixlore.dev>
In-Reply-To: <130785@nixpkgs.nixlore.dev>
References: <130785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130785#issuecomment-917317247
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about `Fails on some darwin systems and hydra`? Then the next person won't be tempted to re-enable the tests just because they work locally.
