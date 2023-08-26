From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdiff-backup: 2.0.5 -> 2.2.5
Date: Sat, 26 Aug 2023 15:54:07 +0000
Message-ID: <250370.c1694393629@nixpkgs.nixlore.dev>
In-Reply-To: <250370@nixpkgs.nixlore.dev>
References: <250370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250370#issuecomment-1694393629
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately you missed `librsync` in `buildInputs`. Added and pushed.
