From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.getExe: Do not make assumptions about the main program
Date: Thu, 03 Aug 2023 01:42:32 +0000
Message-ID: <246386.c1663175645@nixpkgs.nixlore.dev>
In-Reply-To: <246386@nixpkgs.nixlore.dev>
References: <246386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246386#issuecomment-1663175645
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you telling me `mainProgram` is null by default??

What about this? https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-mainProgram
