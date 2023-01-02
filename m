From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hassil: 0.1.3 -> 0.1.4
Date: Mon, 02 Jan 2023 19:09:56 +0000
Message-ID: <208219.c1369154690@nixpkgs.nixlore.dev>
In-Reply-To: <208219@nixpkgs.nixlore.dev>
References: <208219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208219#issuecomment-1369154690
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All files in there seems to come from the grammar:

> lib/python3.10/site-packages/hassil/grammar/

However since its mostly readable python, it wouldn't be end of the world to not build it from source.
