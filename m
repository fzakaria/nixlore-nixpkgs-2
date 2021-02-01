From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 01 Feb 2021 22:19:44 +0000
Message-ID: <100655.c771199416@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771199416
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked, and cachix says I'm at 4,3 GiB. I will upload the steam one if it isn't there already, though.

Edit: I think the problem was that I was giving cachix the path to the out folder, not the .drv. Its uploading more things now, so maybe its right this time.
