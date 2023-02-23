From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_netcoredbg_2.0.0-895_=E2=86=92_2.2.0-961?=
Date: Thu, 23 Feb 2023 09:22:32 +0000
Message-ID: <217720.c1441430189@nixpkgs.nixlore.dev>
In-Reply-To: <217720@nixpkgs.nixlore.dev>
References: <217720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217720#issuecomment-1441430189
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see the PR mentioned above. I'm able to successfully build the new version in it but cannot run it due to problems with `libdbgshim.so` which are currently beyond me.

EDIT: I believe I've successfully fixed the problems and the new netcoredbg now runs ok. See the above PR.
