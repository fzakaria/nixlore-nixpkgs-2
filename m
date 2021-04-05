From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Backport_=E2=80=98Add_=E2=80=9Cplace-cursor-at?= =?utf-8?q?=E2=80=9D_to_top-level_packages=E2=80=99_to_=E2=80=98release-20?= =?utf-8?q?.09=E2=80=99_branch?=
Date: Mon, 05 Apr 2021 22:33:21 +0000
Message-ID: <118626.c813688337@nixpkgs.nixlore.dev>
In-Reply-To: <118626@nixpkgs.nixlore.dev>
References: <118626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118626#issuecomment-813688337
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I actually can’t see any merge conflict here. My simple commit is on top of current `release-20.09` (cb2fbad3456863402ff74d8ac05ecf358ce5797d) and I see no conflicts locally. I initially created this PR targeting `master` branch, just an accident. I changed then the target to `release-20.09`, maybe CI got hairy due to this?
