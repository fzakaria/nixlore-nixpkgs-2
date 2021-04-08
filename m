From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_treewide:_fix_eval_without_aliases_after_9378fd?= =?utf-8?q?f87e0626e8c63a90a378c3=E2=80=A6?=
Date: Thu, 08 Apr 2021 12:19:18 +0000
Message-ID: <118805.c815747012@nixpkgs.nixlore.dev>
In-Reply-To: <118805@nixpkgs.nixlore.dev>
References: <118805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118805#issuecomment-815747012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did this slip past ofborg? All checks except darwin where green when I merged this. Maybe we are missing some recurseInto at places?
