From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evaluation error blocking nixos-unstable
Date: Sun, 01 Aug 2021 16:21:18 +0000
Message-ID: <132328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132328
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: [json.exception.type_error.302] type must be string, but is null

https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors

It's not the first time we had a similar one.  I consider them hard to track to their cause.

The channel has been blocked for a different reason for several days already (~5 days old now), so this is quite unpleasant.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132328
