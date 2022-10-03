From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=A6=9D_NixOS_22.11_-_Feature_Freeze_&_Release_Blocker?= =?utf-8?q?s?=
Date: Mon, 03 Oct 2022 11:35:24 +0000
Message-ID: <194208.c1265310695@nixpkgs.nixlore.dev>
In-Reply-To: <194208@nixpkgs.nixlore.dev>
References: <194208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194208#issuecomment-1265310695
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Cinnamon: We successfully landed [5.4](https://github.com/NixOS/nixpkgs/pull/181918) already so no blockers from my side. I do aware that [mozjs78 removal](https://github.com/NixOS/nixpkgs/issues/157874) is added as a blocker and cjs still uses it for language bindings, we will surely take action when update is possible.
- Pantheon: Also no blocking issues but GNOME 43 do [affect this DE](https://discourse.nixos.org/t/help-testing-gnome-pantheon-cinnamon-co-needed/21935/11) and we are trying to minimize the regression it brings.
