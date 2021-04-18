From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.pikepdf: add patch for CVE-2021-29421
Date: Sun, 18 Apr 2021 12:44:34 +0000
Message-ID: <119787.c821986230@nixpkgs.nixlore.dev>
In-Reply-To: <119787@nixpkgs.nixlore.dev>
References: <119787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119787#issuecomment-821986230
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmmmm. `ocrmypdf` doesn't _appear_ to be already broken for aarch64. Looks like a fairly weird python threading crash. I don't have an aarch64 machine myself to test with though.
