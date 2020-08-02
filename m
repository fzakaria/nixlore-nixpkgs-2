From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `iris` mesa driver segfaults
Date: Sun, 02 Aug 2020 08:27:27 +0000
Message-ID: <94444.c667645045@nixpkgs.nixlore.dev>
In-Reply-To: <94444@nixpkgs.nixlore.dev>
References: <94444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94444#issuecomment-667645045
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change:

1. Mesa seems to be actually built with `iris` driver, even without extra configuration
2. There's no segfault
