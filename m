From: "dryya" <dryya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mindustry-wayland crashes
Date: Thu, 02 Mar 2023 21:53:07 +0000
Message-ID: <198903.c1452598519@nixpkgs.nixlore.dev>
In-Reply-To: <198903@nixpkgs.nixlore.dev>
References: <198903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198903#issuecomment-1452598519
X-GitHub-Login: dryya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue can be closed, mindustry-wayland is working fine on 22.11 and up.

The issue was fixed in Arc commit https://github.com/Anuken/Arc/commit/81877c590e0761074667e3d3f978e1557853974d, which was released in version 141, and nixpkgs updated to it in https://github.com/NixOS/nixpkgs/pull/210628.
