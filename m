From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: use lib.cleanSource
Date: Fri, 12 Feb 2021 16:59:22 +0000
Message-ID: <112422.c778315296@nixpkgs.nixlore.dev>
In-Reply-To: <112422@nixpkgs.nixlore.dev>
References: <112422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112422#issuecomment-778315296
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this makes `nix-build` not actually need to run twice. Thanks!
