From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Buildbot
Date: Mon, 03 Apr 2023 10:56:43 +0000
Message-ID: <224459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224459
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Buildbot fails to build on unstable because it need sqlalchemy 1.x.

Change introduced here: https://github.com/NixOS/nixpkgs/pull/218614

See hydra logs: https://hydra.nixos.org/build/214636212/nixlog/1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224459
