From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_seahub_9.0.10_=E2=86=92_11.0.0?=
Date: Tue, 24 Oct 2023 20:06:47 +0000
Message-ID: <258719.c1777956884@nixpkgs.nixlore.dev>
In-Reply-To: <258719@nixpkgs.nixlore.dev>
References: <258719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258719#issuecomment-1777956884
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also note that there is a PR to update to 10

Oh, nice. I see you added a reviewer too. Does it make sense to get your PR in before I create one to update to seafile 11, especially since 11 is beta (I hadn't noticed that)? Would it help if I review it?

> The update process is fairly barebone: we [execute specific sql scripts](https://github.com/NixOS/nixpkgs/pull/249523/files#diff-572c464e17125d710f133a40a49ea350572f4a9a2a23c3ab3c571f6ca1fcb98bR229-R230).

Oh, I saw that but think I saw somewhere that seafile's update script does a bit more than just applying changes to the sqlite DB. But I might be misremembering. In any case, you've done this before and I have just installed seafile a month ago, so I think it's safe to ignore whatever I think I saw for now.
