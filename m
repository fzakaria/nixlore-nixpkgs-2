From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin.postFixupSignHook: use absolute path to codesign_allocate
Date: Wed, 28 Dec 2022 16:17:47 +0000
Message-ID: <208120.c1366767382@nixpkgs.nixlore.dev>
In-Reply-To: <208120@nixpkgs.nixlore.dev>
References: <208120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208120#issuecomment-1366767382
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I am extremely out of my depth here, I can see effort being taken to avoid linking ncurses in stage 4 but after this change we want it in stage 2.
