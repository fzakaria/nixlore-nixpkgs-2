From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpt2tc: fix url switching to web.archive.org
Date: Fri, 10 Feb 2023 12:31:01 +0000
Message-ID: <215681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215681
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gpt2tc: mark broken
* Download fails
* Package is unavailable at upstream
  Upstream: https://bellard.org/libnc/

(I'm only marking broken because showed up on SDL2 downstream builds)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215681
base-commit: e6582657fee9abbbd6be7819449e43c114fce22e
