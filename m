From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix glibc issue on darwin
Date: Wed, 23 Aug 2023 11:21:35 +0000
Message-ID: <250931.c1689783388@nixpkgs.nixlore.dev>
In-Reply-To: <250931@nixpkgs.nixlore.dev>
References: <250931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250931#issuecomment-1689783388
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe dpkg builds OK, but the bugs are catched only in runtime (_segmentation fault_, anyone?).
