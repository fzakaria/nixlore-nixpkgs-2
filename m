From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lima: 0.13.0 -> 0.14.2
Date: Wed, 04 Jan 2023 19:37:46 +0000
Message-ID: <206285.c1371339832@nixpkgs.nixlore.dev>
In-Reply-To: <206285@nixpkgs.nixlore.dev>
References: <206285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206285#issuecomment-1371339832
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lima` provides binaries, and this may be a case where it makes sense to use them for macOS. `nixpkgs` could provide a `lima-binary` package so that the user has a choice about which one to use.

Could be an idea also. 
I'm honestly more concern over having it breaks on users using a version of macos prior to 13.0.
