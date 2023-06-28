From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: add retry
Date: Wed, 28 Jun 2023 17:57:39 +0000
Message-ID: <238452.r1503677401@nixpkgs.nixlore.dev>
In-Reply-To: <238452@nixpkgs.nixlore.dev>
References: <238452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238452#pullrequestreview-1503677401
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This will probably get removed when we refactor to use another request library (which would ideally have at least connection error retry logic built-in), but this is acceptable for now. Thank you!

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
