From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chowtapemodel: unstable-2020-12-12 -> 2.10.0
Date: Sun, 26 Dec 2021 20:04:30 +0000
Message-ID: <136762.c1001234053@nixpkgs.nixlore.dev>
In-Reply-To: <136762@nixpkgs.nixlore.dev>
References: <136762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136762#issuecomment-1001234053
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because epoxy is an alias to libepoxy, and aliases are forbidden by CI.
