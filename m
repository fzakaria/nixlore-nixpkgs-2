From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: use patched git version from gitaly
Date: Wed, 22 Jun 2022 15:00:11 +0000
Message-ID: <174393.c1163221609@nixpkgs.nixlore.dev>
In-Reply-To: <174393@nixpkgs.nixlore.dev>
References: <174393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174393#issuecomment-1163221609
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly because it's decoupled from the version of gitaly and just implements a workaround that should be removed when the bug is fixed upstream.
