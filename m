From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasionally, buildNpmPackage fails to download node_modules
Date: Mon, 09 Oct 2023 01:31:28 +0000
Message-ID: <257805.c1752237429@nixpkgs.nixlore.dev>
In-Reply-To: <257805@nixpkgs.nixlore.dev>
References: <257805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257805#issuecomment-1752237429
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can reproduce this quite consistently with my 32 threads
running with `--cores 1` works so if anyone needs a temporary work around do that
