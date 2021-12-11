From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3.withProvers: add dontUnpack
Date: Sat, 11 Dec 2021 10:33:13 +0000
Message-ID: <149459.c991591565@nixpkgs.nixlore.dev>
In-Reply-To: <149459@nixpkgs.nixlore.dev>
References: <149459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149459#issuecomment-991591565
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This 0 matches the length of the list given as argument to `withProvers`. You can also try with a non-empty list (you may put `z3`, `cvc4`, `alt-ergo` or other provers in the list).
