From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapid-photo-downloader: 0.9.18 -> 0.9.34
Date: Mon, 16 Jan 2023 20:23:08 +0000
Message-ID: <207166.c1384519580@nixpkgs.nixlore.dev>
In-Reply-To: <207166@nixpkgs.nixlore.dev>
References: <207166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207166#issuecomment-1384519580
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could try to invoke `rapid-photo-downloader --detailed-version` which at least tries to initialize enough of the application that, iirc, it was failing before this PR.

In #210262 I suggested usage / `--help` for the same purpose, and yes, `--{detailed,}-version` fail.
