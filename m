From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_netsurf:_3.9_=E2=86=92_3.10?=
Date: Wed, 26 Aug 2020 20:35:00 +0000
Message-ID: <96177.c681109723@nixpkgs.nixlore.dev>
In-Reply-To: <96177@nixpkgs.nixlore.dev>
References: <96177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96177#issuecomment-681109723
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified with gtk3:

![image](https://user-images.githubusercontent.com/132835/91345881-102e0a80-e7ae-11ea-91c7-b5a7ba275343.png)


* * *

Tracked the GTK2 issue down to:

 * https://source.netsurf-browser.org/netsurf.git/commit/?id=11aa682154af6e0d4c7920bb2983df5a6ded126f
