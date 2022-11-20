From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Sun, 20 Nov 2022 02:31:43 +0000
Message-ID: <174634.c1321017808@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#issuecomment-1321017808
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just noticed this. Fine with removing `avogadro`. I inherited it, it isn't something I have ever used. Also means we can remove `openbabel2` since `avogadro` is the only package still using it. I can submit a PR doing it if you want
