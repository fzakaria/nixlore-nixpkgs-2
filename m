From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS boots to tty1 instead of graphical session
Date: Tue, 13 Aug 2024 15:16:06 +0000
Message-ID: <251974.c2286507306@nixpkgs.nixlore.dev>
In-Reply-To: <251974@nixpkgs.nixlore.dev>
References: <251974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251974#issuecomment-2286507306
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same issue. is this an Nvidia problem?
It only happens when I switched back the LTS kernel  (6.6) and downgraded the nvidia driver to production(550).
