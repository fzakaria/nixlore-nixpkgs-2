From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.9 -> 1.1.0
Date: Sun, 17 Sep 2023 09:43:43 +0000
Message-ID: <254532.c1722438026@nixpkgs.nixlore.dev>
In-Reply-To: <254532@nixpkgs.nixlore.dev>
References: <254532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254532#issuecomment-1722438026
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> f842c1bcf9264431cd3b15429a72b7dafbe80509 added an rpath on darwin

That did it. Proposed the workaround as https://github.com/NixOS/nixpkgs/pull/255630
