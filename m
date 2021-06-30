From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cypress.tests.example: Generate files
Date: Wed, 30 Jun 2021 18:06:48 +0000
Message-ID: <128799.patch.6050b7079d60@nixpkgs.nixlore.dev>
In-Reply-To: <128799@nixpkgs.nixlore.dev>
References: <128799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128799/commits/6050b7079d602f28e13b0cc09ce2ab3387212b7c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cypress-example-kitchensink.nix           |    17 +
 .../cypress-example-kitchensink/node-env.nix  |   567 +
 .../node-packages.nix                         | 10290 ++++++++++++++++
 3 files changed, 10874 insertions(+)
 create mode 100644 pkgs/development/web/cypress/cypress-example-kitchensink/cypress-example-kitchensink.nix
 create mode 100644 pkgs/development/web/cypress/cypress-example-kitchensink/node-env.nix
 create mode 100644 pkgs/development/web/cypress/cypress-example-kitchensink/node-packages.nix

[nixlore: this patch is 396388 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/web/cypress/cypress-example-kitchensink/cypress-example-kitchensink.nix b/pkgs/development/web/cypress/cypress-example-kitchensink/cypress-example-kitchensink.nix
diff --git a/pkgs/development/web/cypress/cypress-example-kitchensink/node-env.nix b/pkgs/development/web/cypress/cypress-example-kitchensink/node-env.nix
diff --git a/pkgs/development/web/cypress/cypress-example-kitchensink/node-packages.nix b/pkgs/development/web/cypress/cypress-example-kitchensink/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6050b7079d602f28e13b0cc09ce2ab3387212b7c.patch
