From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: build with Qt6
Date: Thu, 04 May 2023 06:55:20 +0000
Message-ID: <227301.c1534180863@nixpkgs.nixlore.dev>
In-Reply-To: <227301@nixpkgs.nixlore.dev>
References: <227301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227301#issuecomment-1534180863
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got similar (but different) warnings:

```
[08:52:26] [warning] In /nix/store/dlqrinrvpw234k2q1hsb5x4y0k90jw46-qtdeclarative-5.15.8-bin/lib/qt-5.15.8/qml/QtQml/Models.2/libmodelsplugin.so: Plugin uses incompatible Qt library (5.15.0) [release]
[08:52:26] [warning] In /nix/store/dlqrinrvpw234k2q1hsb5x4y0k90jw46-qtdeclarative-5.15.8-bin/lib/qt-5.15.8/qml/QtQml/WorkerScript.2/libworkerscriptplugin.so: Plugin uses incompatible Qt library (5.15.0) [release]
```
