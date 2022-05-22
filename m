From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picom fails to start
Date: Sun, 22 May 2022 15:55:04 +0000
Message-ID: <136969.c1133924915@nixpkgs.nixlore.dev>
In-Reply-To: <136969@nixpkgs.nixlore.dev>
References: <136969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136969#issuecomment-1133924915
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that it happens a lot, when I have a mismatch between the nixpkg my picom was build from and the nixpkgs that the rest of my system uses. Like e.g. when I install picom from unstable because that has bugfixes but am still on 21.11.
