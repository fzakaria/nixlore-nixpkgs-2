From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlcipher: enable JSON1 extension
Date: Fri, 14 Jan 2022 12:38:17 +0000
Message-ID: <154863.r852870168@nixpkgs.nixlore.dev>
In-Reply-To: <154863@nixpkgs.nixlore.dev>
References: <154863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154863#pullrequestreview-852870168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> @SuperSandro2000 unfortunately the CFLAGS array isn't available but I saw that NIX_CFLAGS_COMPILE string is there. This may not be a great idea but it works :)

and it is way better than keeping a list of ~15 strings in sync.

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
