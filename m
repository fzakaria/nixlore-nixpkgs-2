From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl_3_1: init at 3.1.3
Date: Tue, 08 Aug 2023 17:53:06 +0000
Message-ID: <244893.c1670053374@nixpkgs.nixlore.dev>
In-Reply-To: <244893@nixpkgs.nixlore.dev>
References: <244893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244893#issuecomment-1670053374
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was also discussed on PR #221206

You've already linked it, but to quote myself "I intend to keep OpenSSL on LTS releases".

Obviously, I'm not even listed as a maintainer, so I don't really have any say in this and I won't try to block you, but that's what I suggest anyone to do that feels like maintaining openssl in nixpkgs.

When I tried bumping to 3.1.x in #221206, I couldn't even manage to build up to systemd.
