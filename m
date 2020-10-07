From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt5: 5.14.2 -> 5.15.1
Date: Wed, 07 Oct 2020 10:41:04 +0000
Message-ID: <99933.c704851116@nixpkgs.nixlore.dev>
In-Reply-To: <99933@nixpkgs.nixlore.dev>
References: <99933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99933#issuecomment-704851116
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not solve #99937

It cannot, because qt5 is overridden in `pythonInterpreters`.
