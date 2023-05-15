From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: patch to fix MAP_32BIT crashes, e.g. Haskell
Date: Mon, 15 May 2023 10:42:52 +0000
Message-ID: <231393.c1547619463@nixpkgs.nixlore.dev>
In-Reply-To: <231393@nixpkgs.nixlore.dev>
References: <231393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231393#issuecomment-1547619463
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this patch does seem to fix the problem and it looks to be a better patch. I'll do a bit more testing and then vendor it.
