From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon workspace switching animation looks really bad
Date: Wed, 01 Dec 2021 23:54:38 +0000
Message-ID: <148185.c984163718@nixpkgs.nixlore.dev>
In-Reply-To: <148185@nixpkgs.nixlore.dev>
References: <148185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148185#issuecomment-984163718
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not being more specific, I was in a hurry to get some assignments done until midnight. I meant the way the workspace doesn't finish smoothly sliding in, instead opting to jump into place once it reaches the last sixth of the screen. This jumpiness is also present in your recording. But maybe this grey space is caused by the same underlying problem, I don't know.

This looks very distracting coming from 21.05 where it was fully smooth. And it looks even more wrong because going to the workspace overview first (`Super` + `↓`) and then switching workspaces shows a completely smooth animation as expected. That's why I reported it here, because I assumed they wouldn't have shipped that in their own distro considering all the other animations *are* smooth.
