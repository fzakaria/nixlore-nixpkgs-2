From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo-bolero: init at 0.6.2
Date: Tue, 10 May 2022 14:37:21 +0000
Message-ID: <172344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172344
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

THIS IS NOT YET READY TO MERGE: I haven't managed yet to actually fuzz with it so there may still be something wrong with it. That said it already works for generating code

### nixpkgs-check report

**version:** `nixpkgs-check v0.1.0` on NixOS 21.11, sandbox = "true"
**packages declared changed:** {"cargo-bolero"}
**manual tests declared performed:**
 * ✔ built on NixOS
 * 😢 not built on MacOS
 * 😢 not built on Other Linux distributions
 * generated a test case to verify things seem to build

**complies with contributing.md:** ✔ yes
**package cargo-bolero:** 💚 started building again
**tests of cargo-bolero:** 😢 there are no tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172344
base-commit: 2a5f9fcde65629554f39d683db02a98a6c054756
