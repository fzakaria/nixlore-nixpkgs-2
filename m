From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Mon, 13 Sep 2021 02:48:02 +0000
Message-ID: <130847.c917792305@nixpkgs.nixlore.dev>
In-Reply-To: <130847@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#issuecomment-917792305
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding closure size, I was wondering if we couldn't implement a `features` options where people could choose which dependencies they would want (depending on which board they had. Of course if people wanted to flash multiple boards, they could choose all the features).
Note that this is just a suggestion and does not need to be implemented in that PR or at all for that matter.
