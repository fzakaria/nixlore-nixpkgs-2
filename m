From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krane: fix darwin build
Date: Sat, 16 Oct 2021 14:53:32 +0000
Message-ID: <141764.c944927119@nixpkgs.nixlore.dev>
In-Reply-To: <141764@nixpkgs.nixlore.dev>
References: <141764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141764#issuecomment-944927119
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `ofborg-eval-nixpkgs-tarball` failed because the builder ran out of disk space.
