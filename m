From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/httpd:_provide_a_stable_path_stable_path_?= =?utf-8?q?to_the_configuration_f=E2=80=A6?=
Date: Wed, 12 May 2021 02:38:33 +0000
Message-ID: <122658.c839389070@nixpkgs.nixlore.dev>
In-Reply-To: <122658@nixpkgs.nixlore.dev>
References: <122658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122658#issuecomment-839389070
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching that @lukegb ... I had done my testing in a different `git` worktree and missed copying the two `restartTriggers` lines :man_facepalming:
