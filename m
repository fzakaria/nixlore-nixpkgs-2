From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Typecheck TestScript
Date: Thu, 02 Jun 2022 10:05:31 +0000
Message-ID: <171280.c1144681342@nixpkgs.nixlore.dev>
In-Reply-To: <171280@nixpkgs.nixlore.dev>
References: <171280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171280#issuecomment-1144681342
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok this looks good to me. I can imagine that as soon as we merge this, some people will jump at me for breaking their tests.
For that reason, maybe we should have a discussion first regarding:

- how to disable this if you don't want it
- is it opt-in or opt-out?
