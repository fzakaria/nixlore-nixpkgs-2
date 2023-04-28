From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: assert withUkify -> withEfi
Date: Fri, 28 Apr 2023 21:56:03 +0000
Message-ID: <228805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228805
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Assert that ukify can only be built if the efi toolchain is present.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228805
base-commit: 358a179550508bf2dafdf1657a94b7f65d91c4bf
