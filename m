From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.mapAttrs': fix example
Date: Mon, 16 Jan 2023 09:04:09 +0000
Message-ID: <210995.c1383697757@nixpkgs.nixlore.dev>
In-Reply-To: <210995@nixpkgs.nixlore.dev>
References: <210995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210995#issuecomment-1383697757
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe noogle could add some amount of auto-linking, such that the `nameValuePair` in the description (and maybe even example) links to the appropriate entry? that could provide some real inspectability of this `lib` namespaces that we don't have so far, and avoids inconsistencies between descriptions and examples that optimize for noogle. (and at some point we should figure out a way to do that in the nixpkgs manual too …)
