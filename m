From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sat, 18 Mar 2023 17:57:19 +0000
Message-ID: <218331.c1474932288@nixpkgs.nixlore.dev>
In-Reply-To: <218331@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#issuecomment-1474932288
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/1962985/226125609-fac0bbcd-72e2-4d8f-90b7-b2035da2b76c.png)
Still not ok, ~and to make it worse, the tests fail, so I broke something (most likely when adjusting for #119362)~ [edit: indeed, it was something I forgot when rebasing, tests are ok now]. Marking as WIP until I figure it out.
