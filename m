From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[Backport_release-21.11]_gimp:_2.10.28_?= =?utf-8?q?=E2=86=92_2.10.30?=
Date: Tue, 28 Dec 2021 12:25:20 +0000
Message-ID: <152450.c1002072396@nixpkgs.nixlore.dev>
In-Reply-To: <152450@nixpkgs.nixlore.dev>
References: <152450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152450#issuecomment-1002072396
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport due to https://nvd.nist.gov/vuln/detail/CVE-2021-45463. The changes in the gegl bump are extremely minimal. The changes in the gimp bump are still relatively minor.

I have not tested this. This needs testing.
