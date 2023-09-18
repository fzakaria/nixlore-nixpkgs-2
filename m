From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rewrite `runCommand` interface docs
Date: Mon, 18 Sep 2023 15:52:25 +0000
Message-ID: <255916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255916
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

specifically this corrects the misleading statement that `env` takes environment variables for the derivation.

I'm aware of https://github.com/NixOS/nixpkgs/pull/249721, but this change is smaller and more focused. Maybe we can merge it first.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/255916
base-commit: f81112bbb0f357b80333300c4702ff7538096156
