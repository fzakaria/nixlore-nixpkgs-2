From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pdfminer: 20220319 -> 20220506
Date: Sat, 07 May 2022 04:32:41 +0000
Message-ID: <171883.c1120131924@nixpkgs.nixlore.dev>
In-Reply-To: <171883@nixpkgs.nixlore.dev>
References: <171883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171883#issuecomment-1120131924
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GrahamcOfBor build ocrmypdf

If you add it to the tests then it'll be automatically built

https://github.com/NixOS/nixpkgs/pull/168921/files

I also recommend adding pythonImportsCheck even if there are tests included
