From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubyPackages.libv8: mark broken
Date: Fri, 20 Jan 2023 12:20:00 +0000
Message-ID: <211762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211762
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rubyPackages.libv8: mark broken
  * Errors as: "Failed to build gem native extension."
  * Requires Python 2. Project is abandoned.

Logs: https://termbin.com/q0qu

Please certify this package also errors for you. (I was having some issues on my hosts, kernel related seems likely.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211762
base-commit: 26268af45597004fb3088ddcea74b07024462ce6
