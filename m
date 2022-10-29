From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cava: 0.7.4 -> 0.8.2
Date: Sat, 29 Oct 2022 11:20:19 +0000
Message-ID: <198052.c1295807237@nixpkgs.nixlore.dev>
In-Reply-To: <198052@nixpkgs.nixlore.dev>
References: <198052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198052#issuecomment-1295807237
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 Good point, it actually seems to work without the postConfigure phase at all (tested on NixOS, Kitty, PipeWire).
