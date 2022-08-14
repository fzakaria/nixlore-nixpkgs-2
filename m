From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "qt5, libsForQt5: 5.12 -> 5.14 on darwin"
Date: Sun, 14 Aug 2022 17:13:27 +0000
Message-ID: <185616.c1214417339@nixpkgs.nixlore.dev>
In-Reply-To: <185616@nixpkgs.nixlore.dev>
References: <185616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185616#issuecomment-1214417339
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Search reveals, there is one issue https://github.com/NixOS/nixpkgs/issues/130240
and this one is relevant https://github.com/NixOS/nixpkgs/issues/147817
as the clang 5 toolchain is likely the main cause for incompatibility
