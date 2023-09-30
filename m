From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libsForQt5.mauiPackages: 3.0.0 -> 3.0.1
Date: Sat, 30 Sep 2023 06:15:12 +0000
Message-ID: <252528.r1651646088@nixpkgs.nixlore.dev>
In-Reply-To: <252528@nixpkgs.nixlore.dev>
References: <252528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252528#pullrequestreview-1651646088
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Booth fails with
```
qrc:/views/CameraPage.qml:15:1: module "org.kde.prison.scanner" is not installed
```
Shelf fails with
```
qrc:/views/Viewer/Viewer.qml:8:1: module "org.mauikit.documents" is not installed
```
