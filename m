From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Mon, 27 Sep 2021 14:06:22 +0000
Message-ID: <139144.c927909005@nixpkgs.nixlore.dev>
In-Reply-To: <139144@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#issuecomment-927909005
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libvirt-glib` doesn't build with glib > 2.69 on the latest release. Reading through commits doesn't look like it's been addressed yet, and after a quick search through the mailing list I didn't see any patches either (not that I was super thorough).
