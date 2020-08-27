From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Amazon has killed KindleGen
Date: Thu, 27 Aug 2020 07:02:37 +0000
Message-ID: <96439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96439
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Amazon is no longer hosting KindleGen](https://www.amazon.com/gp/feature.html/?docId=1000765211). Consequently, the [nix kindlegen package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/kindlegen/default.nix) is broken. I suppose we need to choose whether to remove the package or find a mirror?

CC maintainer: @peterhoeg

Side notes: Sadly, its replacement, [Kindle Previewer](https://www.amazon.com/gp/feature.html?ie=UTF8&docId=1000765261), has no Linux support. But on a more positive note, there are other programs that can produce mobi files, some mentioned in [this discussion](https://news.ycombinator.com/item?id=24275231).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96439
