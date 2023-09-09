From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wipeout-rewrite: init at unstable-2023-08-13
Date: Sat, 09 Sep 2023 15:40:05 +0000
Message-ID: <248915.c1712539553@nixpkgs.nixlore.dev>
In-Reply-To: <248915@nixpkgs.nixlore.dev>
References: <248915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248915#issuecomment-1712539553
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem with chdir wrapping, found an alternative approach somewhere in nixpkgs and implemented it here https://github.com/NixOS/nixpkgs/pull/239450/files
