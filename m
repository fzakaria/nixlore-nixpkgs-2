From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vte:_0.72.1_=E2=86=92_0.72.2?=
Date: Wed, 07 Jun 2023 15:31:15 +0000
Message-ID: <236464.c1581067926@nixpkgs.nixlore.dev>
In-Reply-To: <236464@nixpkgs.nixlore.dev>
References: <236464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236464#issuecomment-1581067926
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think any dependent of libssh2 that fails like that should be fixed by: https://github.com/NixOS/nixpkgs/pull/236082 . Let's check this issue again when it lands in master from staing.
