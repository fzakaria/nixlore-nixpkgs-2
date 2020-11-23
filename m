From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr: fix build on Darwin
Date: Mon, 23 Nov 2020 16:46:45 +0000
Message-ID: <104682.c732283394@nixpkgs.nixlore.dev>
In-Reply-To: <104682@nixpkgs.nixlore.dev>
References: <104682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104682#issuecomment-732283394
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> QT513 and above is broken on Darwin

At least `qtbase` should be working right now.

See green builds for:
https://hydra.nixos.org/job/nixpkgs/trunk/nextpnr.x86_64-darwin
