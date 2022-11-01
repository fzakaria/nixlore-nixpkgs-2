From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] find-tarballs.nix: Include patches
Date: Tue, 01 Nov 2022 03:54:15 +0000
Message-ID: <188626.c1297989461@nixpkgs.nixlore.dev>
In-Reply-To: <188626@nixpkgs.nixlore.dev>
References: <188626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188626#issuecomment-1297989461
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you don't apply postFetch, the downloaded file will have a different hash than expected and won't be usable

In the sense of "bit-per-bit" software preservation, is the downloaded file kept? Or is it modified in place?
