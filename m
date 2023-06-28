From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-02-27
Date: Wed, 28 Jun 2023 12:55:26 +0000
Message-ID: <218614.c1611349295@nixpkgs.nixlore.dev>
In-Reply-To: <218614@nixpkgs.nixlore.dev>
References: <218614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218614#issuecomment-1611349295
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please revert or amend commit a8d46a2: package `pypdf2` should not be updated to version 3, it breaks `pdfposter` and probably other things.
