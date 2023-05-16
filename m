From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokuwiki: 2023-04-04 -> 2023-04-04a
Date: Tue, 16 May 2023 07:24:39 +0000
Message-ID: <232160.c1549138954@nixpkgs.nixlore.dev>
In-Reply-To: <232160@nixpkgs.nixlore.dev>
References: <232160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232160#issuecomment-1549138954
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am against backporting this update since 2023-04-04 contains breaking changes over 2022-07-31a (see #225883). I'm working on backporting the fix manually since the diff doesn't apply cleanly to that version.
