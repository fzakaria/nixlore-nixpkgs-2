From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.lwt:_5.4.0_=E2=86=92_5.4.1?=
Date: Fri, 04 Jun 2021 13:44:48 +0000
Message-ID: <125332.c854734892@nixpkgs.nixlore.dev>
In-Reply-To: <125332@nixpkgs.nixlore.dev>
References: <125332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125332#issuecomment-854734892
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked for regressions in the default `ocamlPackages` set and there don't seem to be any apart from `tcpip` which failed for me once, but seems like that was due to a flaky test on a busy machine.
