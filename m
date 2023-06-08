From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.29 -> 0.30
Date: Thu, 08 Jun 2023 11:48:25 +0000
Message-ID: <236494.c1582437086@nixpkgs.nixlore.dev>
In-Reply-To: <236494@nixpkgs.nixlore.dev>
References: <236494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236494#issuecomment-1582437086
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `doCheck = !(stdenv.isDarwin && stdenv.isAarch64)` should suffice.

Pushed that change, fingers crossed
