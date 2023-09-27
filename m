From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/stage-1-systemd:_fix_initrd-fstab_generat?= =?utf-8?q?ion_for_bind_mounts,_a=E2=80=A6?=
Date: Wed, 27 Sep 2023 22:04:13 +0000
Message-ID: <257693.r1647631284@nixpkgs.nixlore.dev>
In-Reply-To: <257693@nixpkgs.nixlore.dev>
References: <257693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257693#pullrequestreview-1647631284
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@NickCao This allows us to remove the `rootPrefix` argument from that function. Can you please do that? And then this looks good to me to merge.
