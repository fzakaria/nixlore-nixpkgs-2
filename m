From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stdenv's ld `-no_uuid` linker flag breaks normal symbolication for debugging + profiling
Date: Fri, 26 Aug 2022 03:06:43 +0000
Message-ID: <178366.c1227992726@nixpkgs.nixlore.dev>
In-Reply-To: <178366@nixpkgs.nixlore.dev>
References: <178366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178366#issuecomment-1227992726
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a stab at the issue and opened https://github.com/NixOS/nixpkgs/pull/188347.
