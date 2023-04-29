From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supergfxctl: 5.0.1 -> 5.1.1
Date: Sat, 29 Apr 2023 16:23:58 +0000
Message-ID: <228940.c1528823542@nixpkgs.nixlore.dev>
In-Reply-To: <228940@nixpkgs.nixlore.dev>
References: <228940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228940#issuecomment-1528823542
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why the patch?

Because the cargo.lock is updated during the build and it leads to a failure. Other package seems to do the same things.

Not I also have an update of the asusd package and service for 4.6.2. I'll tag you on it.
