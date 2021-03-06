From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: 13.0 -> 13.3
Date: Sat, 06 Mar 2021 21:34:27 +0000
Message-ID: <115287.r605788212@nixpkgs.nixlore.dev>
In-Reply-To: <115287@nixpkgs.nixlore.dev>
References: <115287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115287#pullrequestreview-605788212
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please update to license while you are on it? Looks like [`lgpl3Only`](https://github.com/python-telegram-bot/python-telegram-bot#license).

The upstream repo contains [tests](https://github.com/python-telegram-bot/python-telegram-bot/tree/master/tests). Just something we should keep in mind. I doubt that they would work without tweaking.
