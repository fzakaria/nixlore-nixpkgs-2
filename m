From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: Add patch to fix CVE-2020-15117
Date: Tue, 04 Aug 2020 15:14:15 +0000
Message-ID: <94041.c668656591@nixpkgs.nixlore.dev>
In-Reply-To: <94041@nixpkgs.nixlore.dev>
References: <94041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94041#issuecomment-668656591
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Enzime: Note that this still needs a backport to stable (see the label), but I currently don't have time to fix the conflicts plus I'm not even using Synergy [anymore](https://github.com/NixOS/nixpkgs/commit/3873e0d191728eabd3f0f732ffcb3e67892a3081), so I can't adequately test it.
