From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add fakeSri256 and fakeSri512
Date: Sun, 27 Aug 2023 20:40:11 +0000
Message-ID: <251785.c1694757337@nixpkgs.nixlore.dev>
In-Reply-To: <251785@nixpkgs.nixlore.dev>
References: <251785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251785#issuecomment-1694757337
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need `fakeSri256` when there is already `fakeHash`?

Similarity. If we are adding `fakeSri512`, then why not a similar (even if overloaded) `fakeSri256`?
