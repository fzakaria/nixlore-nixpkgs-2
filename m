From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 2022-12 -> 2023-03
Date: Wed, 12 Apr 2023 18:37:24 +0000
Message-ID: <224928.c1505750229@nixpkgs.nixlore.dev>
In-Reply-To: <224928@nixpkgs.nixlore.dev>
References: <224928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224928#issuecomment-1505750229
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unable to test on `aarch64`

Ran `nixpkgs-review` and tried launching `eclipses.eclipse-java` on aarch64-linux, seems fine. Don't have any project to test it with right now though.
![screenshot20230412_201702939](https://user-images.githubusercontent.com/23431373/231549835-a4c06e16-f238-4b5f-871a-a81b7a404e72.png)

---

Result of `nixpkgs-review pr 224928` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- eclipses.eclipse-committers
- eclipses.eclipse-cpp
- eclipses.eclipse-java
- eclipses.eclipse-jee
- eclipses.eclipse-modeling
- eclipses.eclipse-platform
- eclipses.eclipse-rcp
- eclipses.eclipse-sdk
