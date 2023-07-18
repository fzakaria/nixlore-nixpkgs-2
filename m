From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 4d-minesweeper: init at 2.0
Date: Tue, 18 Jul 2023 08:11:56 +0000
Message-ID: <244054.c1639731604@nixpkgs.nixlore.dev>
In-Reply-To: <244054@nixpkgs.nixlore.dev>
References: <244054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244054#issuecomment-1639731604
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the binary is a folder too deep:
```
./result/bin/4d-minesweeper/4d-minesweeper
```
it should be
```
./result/bin/4d-minesweeper
```
