From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foonathan-memory: init at 0.7-3
Date: Tue, 30 Jan 2024 09:17:53 +0000
Message-ID: <254526.c1916395025@nixpkgs.nixlore.dev>
In-Reply-To: <254526@nixpkgs.nixlore.dev>
References: <254526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254526#issuecomment-1916395025
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a small improvement to use `finalAttrs.finalPackage.doCheck` for building tests.
