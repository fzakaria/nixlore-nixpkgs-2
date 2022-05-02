From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bisected Regression: Bismuth Broken
Date: Mon, 02 May 2022 21:57:31 +0000
Message-ID: <171318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171318
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23 

Commit dca930fa9f9a192e17f5839e727b2402ce39db63 broke Bismuth for me.
Since then it does not start up and Plasma works as if it was never installed.

I use Plasma Wayland with almost no KDE customizations in the configuration flake.
I am open to more questions, if needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171318
