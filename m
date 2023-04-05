From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clasp-common-lisp: set correct platforms
Date: Wed, 05 Apr 2023 15:31:58 +0000
Message-ID: <224823.c1497689394@nixpkgs.nixlore.dev>
In-Reply-To: <224823@nixpkgs.nixlore.dev>
References: <224823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224823#issuecomment-1497689394
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, looks broken on x86_64-darwin: `error: use of undeclared identifier 'aligned_alloc'`
