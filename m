From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] ghc.withPackages: Add wrapper for ghcide
Date: Thu, 04 Jun 2020 10:34:58 +0000
Message-ID: <89450.c638767049@nixpkgs.nixlore.dev>
In-Reply-To: <89450@nixpkgs.nixlore.dev>
References: <89450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89450#issuecomment-638767049
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One crazy thought I had about this was: Maybe we just want to wrap all installed binaries like that, that would remove the special casing.
But I am not sure what negative side effects that could have …
