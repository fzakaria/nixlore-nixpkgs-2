From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotab: patch out unnecessary "import pip" in setup.py
Date: Sat, 12 Aug 2023 07:43:11 +0000
Message-ID: <248601.c1675769348@nixpkgs.nixlore.dev>
In-Reply-To: <248601@nixpkgs.nixlore.dev>
References: <248601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248601#issuecomment-1675769348
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes sense, I'm just wondering why no Darwin user has ever noticed that this is needed, for the scipy package for example, which is much more common than this.
