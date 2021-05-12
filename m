From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20210127 -> 20210412
Date: Wed, 12 May 2021 22:03:25 +0000
Message-ID: <122103.c840124603@nixpkgs.nixlore.dev>
In-Reply-To: <122103@nixpkgs.nixlore.dev>
References: <122103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122103#issuecomment-840124603
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 This commit will also need to be rebased against master. The recent rename of gnome3 -> gnome will result in a successful, but incorrect merge to master that will fail to build. https://github.com/NixOS/nixpkgs/pull/122107.
