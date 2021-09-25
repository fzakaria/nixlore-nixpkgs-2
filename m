From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissat: init at 2.0.1
Date: Sat, 25 Sep 2021 04:48:45 +0000
Message-ID: <139294.c927010234@nixpkgs.nixlore.dev>
In-Reply-To: <139294@nixpkgs.nixlore.dev>
References: <139294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139294#issuecomment-927010234
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set `checkInput` with drat-trim and p7.
We can ignore the message about drabt, because either drat-trim or drabt is required to check all tests. Both are proof checkers.
