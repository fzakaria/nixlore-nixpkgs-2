From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: Add libiconv for tests on x86_64-darwin
Date: Fri, 08 Apr 2022 14:19:11 +0000
Message-ID: <167879.c1092912202@nixpkgs.nixlore.dev>
In-Reply-To: <167879@nixpkgs.nixlore.dev>
References: <167879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167879#issuecomment-1092912202
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops me and @jonringer missed the failure in https://github.com/NixOS/nixpkgs/pull/167114 https://github.com/NixOS/nixpkgs/runs/5822993769

if https://github.com/NixOS/ofborg/pull/596 is merged then skipped jobs would be skipped instead of neutral and only failed jobs would be neutral
