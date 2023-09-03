From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: update package, init module, add vm test
Date: Sun, 03 Sep 2023 14:16:45 +0000
Message-ID: <253022.c1704318064@nixpkgs.nixlore.dev>
In-Reply-To: <253022@nixpkgs.nixlore.dev>
References: <253022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253022#issuecomment-1704318064
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```If set to "strict" the entire file system hierarchy is mounted read-only, ```
You're right! https://www.freedesktop.org/software/systemd/man/systemd.exec.html
