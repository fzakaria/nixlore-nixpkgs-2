From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: REQUEST: Add the Taichi Python package
Date: Sun, 21 May 2023 20:26:58 +0000
Message-ID: <143181.c1556283268@nixpkgs.nixlore.dev>
In-Reply-To: <143181@nixpkgs.nixlore.dev>
References: <143181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143181#issuecomment-1556283268
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you can write a stdenv.mkDerivation directly instead of relying on buildPythonPackage
