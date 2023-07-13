From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The version of aseprite is too low, can you synchronize and update it?
Date: Thu, 13 Jul 2023 13:17:05 +0000
Message-ID: <243186.c1634229027@nixpkgs.nixlore.dev>
In-Reply-To: <243186@nixpkgs.nixlore.dev>
References: <243186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243186#issuecomment-1634229027
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aseprite` is pinned to 1.1.7 because that's the last version of Aseprite to be GPL-licensed. `aseprite-unfree` is the one that's supposed to continue being updated, it's currently at 1.2.16.3.

- For a free continuation of `aseprite`, try `libresprite`.
- For an update to `aseprite-unfree`, there is already a tracking issue: https://github.com/NixOS/nixpkgs/issues/128308
