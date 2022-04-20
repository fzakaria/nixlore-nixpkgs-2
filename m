From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_[staging-21.11]_libinput:_1.19.1_=E2=86=92_1.19?= =?utf-8?q?.4?=
Date: Wed, 20 Apr 2022 15:51:42 +0000
Message-ID: <169401.c1104094297@nixpkgs.nixlore.dev>
In-Reply-To: <169401@nixpkgs.nixlore.dev>
References: <169401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169401#issuecomment-1104094297
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unclear to me if the clean up, docs build fix and maintainer changes need to be backported. I know jtojnar does not maintain things on stable anyway.

The bump to 1.19.4 should include `Fixes: CVE-2022-1215`.
