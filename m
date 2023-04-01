From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update jetbrains IDEs
Date: Sat, 01 Apr 2023 22:59:26 +0000
Message-ID: <223149.c1493160102@nixpkgs.nixlore.dev>
In-Reply-To: <223149@nixpkgs.nixlore.dev>
References: <223149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223149#issuecomment-1493160102
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like historically these updates have used a `jetbrains: [update-msg]` format

```
commit e1fa54a56982c5874f6941703c8b760541e40db1

    jetbrains: build and minor version updates

commit f6aa4144d0c38231d8c383facf40f63b13759bb5

    jetbrains: 2022.3.2 -> 2022.3.3

commit 8476f94720f51ee030a8bc9cb3fbae31f12ba979

    update jetbrains IDEs

commit 40ef3bb63d4b6cf66aeb8468a0e8349cbc5aa5ca


    jetbrains: update

commit 8c46c7ae2397286f1b3a0fd8fe0af4aef19800e9

    jetbrains.gateway: Switch to release channel

commit 52ac262ebd702efe00031e5ce84f2f5d63c5b2d0

    jetbrains.idea-ultimate: Update download link

commit 26534bf9fd519240cca86c49394e6a137b920a71

    jetbrains: update to latest release
```
