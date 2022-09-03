From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nspawn containers: doc recommends option (wantedBy) that doesn't work
Date: Sat, 03 Sep 2022 23:42:31 +0000
Message-ID: <189499.c1236214148@nixpkgs.nixlore.dev>
In-Reply-To: <189499@nixpkgs.nixlore.dev>
References: <189499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189499#issuecomment-1236214148
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d that doesn't change the fact that we have a problematic NixOS option (`systemd.nspawn.<name>.wantedBy`) that doesn't function.
