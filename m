From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: Make it possible for it to not reference cc at all
Date: Sun, 08 Nov 2020 23:14:33 +0000
Message-ID: <90151.c723680732@nixpkgs.nixlore.dev>
In-Reply-To: <90151@nixpkgs.nixlore.dev>
References: <90151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90151#issuecomment-723680732
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, and checked once more that `jitSupport = false;` creates a ruby without gcc reference.
