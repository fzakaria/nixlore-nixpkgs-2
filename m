From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 11 May 2022 18:22:02 +0000
Message-ID: <169296.c1124149641@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1124149641
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just testing whether this works out on other Qt6 apps can be helpful though, to catch possible packaging issues.

https://github.com/OPNA2608/nixpkgs/tree/bambootracker-qt6

Aside from the aforementioned thread-greedy Qt6 build, and QMake unavailability increasing the diff size abit: `bambootracker` builds & works fine with Qt6 on x86_64-linux.
