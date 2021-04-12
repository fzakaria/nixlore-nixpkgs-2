From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: fix CVE-2021-23336
Date: Mon, 12 Apr 2021 23:05:47 +0000
Message-ID: <118403.c818299566@nixpkgs.nixlore.dev>
In-Reply-To: <118403@nixpkgs.nixlore.dev>
References: <118403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118403#issuecomment-818299566
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>People keep python2.7 alive for example for NixOps. :disappointed: 

I wonder if PyPy2 is going to be supported (might be, if the engine is the same, and Python2 parsing is not exactly a thing in need of updates), and if NixOps can be simply run on PyPy2
