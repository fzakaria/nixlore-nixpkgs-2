From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-21.11]_Revert_"Merge_pull_req?= =?utf-8?q?uest_#141192_from_helsinki-systems/feat/improve=E2=80=A6?=
Date: Sat, 27 Nov 2021 18:23:37 +0000
Message-ID: <147620.c980780797@nixpkgs.nixlore.dev>
In-Reply-To: <147620@nixpkgs.nixlore.dev>
References: <147620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147620#issuecomment-980780797
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @tomberek and @jonringer 

I decided this was worth a backport since it causes a crashing window manager on switch, which would be a very bad UX for a stable release. Just waiting for a second opinion before merging.
