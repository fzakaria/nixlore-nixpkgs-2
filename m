From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weston: 11.0.2 -> 12.0.1; clean up; adopt
Date: Sat, 27 May 2023 11:34:51 +0000
Message-ID: <234061.r1447323790@nixpkgs.nixlore.dev>
In-Reply-To: <234061@nixpkgs.nixlore.dev>
References: <234061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234061#pullrequestreview-1447323790
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Huge thanks for writing commit messages and splitting the changes into multiple commits! :)
nit: I would've probably reformatted the file with the one package per line style first to make the diffs more readable (the reordering of dependencies makes the diffs a bit "difficult" to read) but that isn't worth the trouble now.

Anyway, I only did a quick review but the changes LGTM. Thanks for cleaning this package up - this was long overdue but I never got around to it. Also thanks for adopting it. I don't use it anymore and don't really have much time for maintaining it currently so I'll probably remove myself as maintainer soon.

Reviewed-by: primeos <primeos@users.noreply.github.com>
