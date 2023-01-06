From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add aarch64-darwin and x86_64-darwin to platforms
Date: Fri, 06 Jan 2023 03:00:10 +0000
Message-ID: <209086.c1373079832@nixpkgs.nixlore.dev>
In-Reply-To: <209086@nixpkgs.nixlore.dev>
References: <209086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209086#issuecomment-1373079832
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binaries are not undesirable per se. And, as an organization, NixOS/nixpkgs is not hostile to binary-only packages.

Sometimes binary-only packages are the only known option (nvidia blobs, boostrap compilers) or the source compilations is overly prohibitive (some Java packages).
