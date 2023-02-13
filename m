From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-pages: 2.1.11 -> 2.1.12
Date: Mon, 13 Feb 2023 17:43:12 +0000
Message-ID: <216173.c1428386768@nixpkgs.nixlore.dev>
In-Reply-To: <216173@nixpkgs.nixlore.dev>
References: <216173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216173#issuecomment-1428386768
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jali-clarke i would prefer to not block a version bump. The other commands still work and are still useful. 

From what I understand the broken flag is meant to prevent evaluating derivations that are known to fail. 

I would prefer to merge this PR and wait for a fix.
