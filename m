From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg segfaulting on login (after greeter) with nvidia drivers
Date: Sun, 18 Dec 2022 12:38:20 +0000
Message-ID: <206663.c1356789638@nixpkgs.nixlore.dev>
In-Reply-To: <206663@nixpkgs.nixlore.dev>
References: <206663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206663#issuecomment-1356789638
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed, the overlay works. I'm up on it now. It needs to locally compile basically all graphical programs, though, so expect to do some waiting if you're using it to fix the same problem.
