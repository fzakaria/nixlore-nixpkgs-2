From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam can't run Cyberpunk 2077 via Proton 5.13 (even though it should)
Date: Thu, 10 Dec 2020 16:51:14 +0000
Message-ID: <106571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106571
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to <https://www.phoronix.com/scan.php?page=news_item&px=Cyberpunk-2077-Proton-Linux>, Cyberpunk 2077 is supposed to run fine on Steam Linux via Proton Proton 5.13. However, I have not been able to run it. The game won't even start up, apparently because there's all kinds of linker errors. I have not been able to run any game with Proton 5.13 on NixOS, to be honest, so I reckon that this is an issue with the way Steam is packaged for NixOS rather than one with Steam itself.

Does anyone have a suggestion how fix that?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106571
