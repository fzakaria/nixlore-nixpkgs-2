From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Tue, 14 Feb 2023 23:20:29 +0000
Message-ID: <215728.c1430521094@nixpkgs.nixlore.dev>
In-Reply-To: <215728@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#issuecomment-1430521094
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds successful. The result has only 2 files. Is that expected?

It's a multiple output package, the interesting part is in the `lib` output. The binaries aren't that important.
