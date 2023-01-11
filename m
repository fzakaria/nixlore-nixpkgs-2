From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dejagnu: disable tests on aarch64-darwin
Date: Wed, 11 Jan 2023 01:34:40 +0000
Message-ID: <210058.c1378126670@nixpkgs.nixlore.dev>
In-Reply-To: <210058@nixpkgs.nixlore.dev>
References: <210058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210058#issuecomment-1378126670
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is that the regression depends on the system version.

I was also thinking the same, yeah -- hadn't made that Zig connection, though! Let me poke the infra folks real quick to confirm that hypothesis...
