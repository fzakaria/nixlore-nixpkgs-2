From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: patch to fix MAP_32BIT crashes, e.g. Haskell
Date: Sat, 13 May 2023 08:41:35 +0000
Message-ID: <231393.c1546598543@nixpkgs.nixlore.dev>
In-Reply-To: <231393@nixpkgs.nixlore.dev>
References: <231393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231393#issuecomment-1546598543
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see.  The regression was later reintroduced after that commit.
