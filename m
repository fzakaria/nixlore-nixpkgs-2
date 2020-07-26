From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] python: aiohue: 1.10.1 -> 2.1.0
Date: Sun, 26 Jul 2020 10:35:25 +0000
Message-ID: <93898.c663971338@nixpkgs.nixlore.dev>
In-Reply-To: <93898@nixpkgs.nixlore.dev>
References: <93898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93898#issuecomment-663971338
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you.

I see that they don't have a testsuite, but you can still add import checks for the more import classes via `pythonImportsCheck`?
