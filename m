From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hdf5: make possible to use the v1.10 API
Date: Mon, 05 Apr 2021 00:26:54 +0000
Message-ID: <118454.c813124235@nixpkgs.nixlore.dev>
In-Reply-To: <118454@nixpkgs.nixlore.dev>
References: <118454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118454#issuecomment-813124235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh you mentioned an issue with `pandas` but I was not able to find the failure on Hydra, what did I miss?

I did a dirty fix for pandas in https://github.com/NixOS/nixpkgs/pull/118512

Edit: Please revert when you have decided what to do with pandas https://github.com/NixOS/nixpkgs/commit/b86327ef9320d385999b65a81ce7146f2aa3ce58
