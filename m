From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Wed, 11 May 2022 08:28:12 +0000
Message-ID: <172366.c1123344901@nixpkgs.nixlore.dev>
In-Reply-To: <172366@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#issuecomment-1123344901
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures are due to timeout building LLVM, but based on my tests in https://github.com/NixOS/nixpkgs/pull/172257 this should work on every platform.
