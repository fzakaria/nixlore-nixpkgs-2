From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pythonPackages.debugpy:_1.4.1_=E2=86=92_1.4.3?=
Date: Sat, 11 Sep 2021 16:59:35 +0000
Message-ID: <137398.c917438878@nixpkgs.nixlore.dev>
In-Reply-To: <137398@nixpkgs.nixlore.dev>
References: <137398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137398#issuecomment-917438878
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build of debugpy was broken by #135611 (see https://hydra.nixos.org/build/151524345), and should be fixed the next time `staging-next` is merged: https://hydra.nixos.org/build/152308109.
