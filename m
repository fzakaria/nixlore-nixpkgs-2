From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: use patched git version from gitaly
Date: Wed, 15 Jun 2022 16:19:14 +0000
Message-ID: <174393.c1156674750@nixpkgs.nixlore.dev>
In-Reply-To: <174393@nixpkgs.nixlore.dev>
References: <174393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174393#issuecomment-1156674750
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing as this isn't dependent on the patches, but the version of git, I've created a simpler alternative in #177776. That gets us a more up-to-date version of git and should be easier to keep updated.
