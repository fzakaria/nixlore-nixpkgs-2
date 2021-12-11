From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] linuxHeaders: fix missing include in swab.h
Date: Sat, 11 Dec 2021 03:22:30 +0000
Message-ID: <149243.c991430525@nixpkgs.nixlore.dev>
In-Reply-To: <149243@nixpkgs.nixlore.dev>
References: <149243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149243#issuecomment-991430525
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc musl stakeholders @alyssais @yu-re-ka @dtzWill

Should this be done conditionally instead, like some of our other musl patches?
