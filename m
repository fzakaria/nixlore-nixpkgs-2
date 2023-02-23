From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.soundfile: 0.11.0 -> 0.12.1
Date: Thu, 23 Feb 2023 20:44:33 +0000
Message-ID: <217857.c1442406717@nixpkgs.nixlore.dev>
In-Reply-To: <217857@nixpkgs.nixlore.dev>
References: <217857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217857#issuecomment-1442406717
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regresses on aarch64-linux, possibly due to https://github.com/bastibe/python-soundfile/commit/556b1375f36c9ee847f970801bd80ad16db76bb6 ?
