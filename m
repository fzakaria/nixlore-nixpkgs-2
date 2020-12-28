From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: fix missing icon issue
Date: Mon, 28 Dec 2020 23:29:37 +0000
Message-ID: <107016.c751895273@nixpkgs.nixlore.dev>
In-Reply-To: <107016@nixpkgs.nixlore.dev>
References: <107016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107016#issuecomment-751895273
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it would be reasonable for `thunderbird-bin` to do the same thing, it doesn’t currently have the missing icon issue, since it doesn’t use `makeDesktopItem`.
