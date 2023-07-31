From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.13 -> 2.2.0-rc4
Date: Mon, 31 Jul 2023 01:20:19 +0000
Message-ID: <246163.r1553776432@nixpkgs.nixlore.dev>
In-Reply-To: <246163@nixpkgs.nixlore.dev>
References: <246163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246163#pullrequestreview-1553776432
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zfs 2.2.0 will also add armv7l to the cpu targets block; please add `isAarch32` in meta.platforms accordingly
