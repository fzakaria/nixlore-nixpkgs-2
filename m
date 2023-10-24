From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ripgrep-all
Date: Tue, 24 Oct 2023 09:20:42 +0000
Message-ID: <250306.c1776838798@nixpkgs.nixlore.dev>
In-Reply-To: <250306@nixpkgs.nixlore.dev>
References: <250306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250306#issuecomment-1776838798
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





> @zaninime I tried updating to `1.0.0-alpha.5`, [it's not good](https://github.com/lelgenio/nixpkgs/commit/7a5cf816ff2ed4bcd28a177616e6fa924c6c0dc1). In particular `adapters=tesseract` does not seem to work. I would advise patching `0.9.6` until `1.0`.

I also tried it. Other than missing Tesseract, was there anything else not good?
