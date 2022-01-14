From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_wireplumber:_0.4.6_=E2=86=92_0.4.7?=
Date: Fri, 14 Jan 2022 16:18:17 +0000
Message-ID: <154881.c1013264181@nixpkgs.nixlore.dev>
In-Reply-To: <154881@nixpkgs.nixlore.dev>
References: <154881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154881#issuecomment-1013264181
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a plan.

A slightly slower option is to watch https://src.fedoraproject.org/rpms/wireplumber/tree/rawhide and see what patches they add on top of the release. The fedora packages are AFAIK maintained by upstream themselves so they should be a safe reference for patch backporting.
