From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add callLocklessFlake
Date: Sun, 15 May 2022 19:36:48 +0000
Message-ID: <167947.c1127007627@nixpkgs.nixlore.dev>
In-Reply-To: <167947@nixpkgs.nixlore.dev>
References: <167947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167947#issuecomment-1127007627
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flakes are deeply flawed when it comes to user facing design/implementation choices. If anything, they should be considered more experimental than they currently are. But maybe I should have more faith in upstream's courage to make (very) breaking changes.

That said, I'll reiterate:
I do not think preemptively removing it is particularly productive.
