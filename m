From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_treewide:_switch_``builtins.fromJSON(builtins.r?= =?utf-8?q?eadFile_./file.json)``=E2=80=A6?=
Date: Wed, 03 Nov 2021 16:29:26 +0000
Message-ID: <144440.r796806375@nixpkgs.nixlore.dev>
In-Reply-To: <144440@nixpkgs.nixlore.dev>
References: <144440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144440#pullrequestreview-796806375
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The old pattern is in people's muscle memory, so it will reoccur. Nonetheless, we might as well use this nice function, considering that it, at least in my experience, it covers all use cases anyway.

Reviewed-by: roberth <roberth@users.noreply.github.com>
