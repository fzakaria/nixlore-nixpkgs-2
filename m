From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_treewide:_lib.concatStrings_(lib.intersperse_..?= =?utf-8?q?.)_->_lib.concatStringsSep_=E2=80=A6?=
Date: Sat, 28 Aug 2021 17:52:52 +0000
Message-ID: <136043.r741045180@nixpkgs.nixlore.dev>
In-Reply-To: <136043@nixpkgs.nixlore.dev>
References: <136043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136043#pullrequestreview-741045180
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Most of these could be further refactored to concatMapStringsSep, but not necessary of course.

0 rebuilds so LGTM

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
