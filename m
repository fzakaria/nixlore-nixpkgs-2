From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update minizinc, clean expression
Date: Fri, 20 Nov 2020 00:11:38 +0000
Message-ID: <104331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104331
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @risicle thanks for https://github.com/NixOS/nixpkgs/pull/99034 , it looks like minizinc has now made releases fixing this (?) per https://github.com/MiniZinc/libminizinc/issues/389 , and an update should allow cleaning the patches out of the expression. Ideally an update to 2.5.2 which is the latest release will work, but the fixes should be incorporaed since I would think 2.5.0. (did not check)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104331
