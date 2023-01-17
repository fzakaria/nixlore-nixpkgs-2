From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/systems/parse.nix: mkSkeletonFromList: improve error message
Date: Tue, 17 Jan 2023 09:47:32 +0000
Message-ID: <211213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211213
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include the system string in the error message to give a bit more context to the user.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211213
base-commit: 682381bf3f24c4d2ddeace757ce506c69b8f7c07
