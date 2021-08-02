From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libmbim: 1.24.8 -> 1.26.0
Date: Mon, 02 Aug 2021 21:11:34 +0000
Message-ID: <132447.c891336155@nixpkgs.nixlore.dev>
In-Reply-To: <132447@nixpkgs.nixlore.dev>
References: <132447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132447#issuecomment-891336155
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the base to `staging`, as this rebuilds a lot (due to it being pulled in by modemmanager -> networkmanager)
