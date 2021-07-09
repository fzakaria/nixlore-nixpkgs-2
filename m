From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule might produce different checksum depending on the platform (linux <> darwin)
Date: Fri, 09 Jul 2021 08:46:34 +0000
Message-ID: <129730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129730
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Discovered in https://github.com/NixOS/nixpkgs/pull/129649/files#r666294752

To investigate this we would need someone with both Linux and macOS to provide the module derivations for both.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129730
