From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_protontricks:_1.6.1_=E2=86=92_1.6.2?=
Date: Wed, 01 Dec 2021 16:06:48 +0000
Message-ID: <148093.c983791400@nixpkgs.nixlore.dev>
In-Reply-To: <148093@nixpkgs.nixlore.dev>
References: <148093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148093#issuecomment-983791400
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's a good question. I was under the impression that we should only backport to fix a broken build / apply security patches, but it looks like https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes says that any non-breaking updates are also ok too.
