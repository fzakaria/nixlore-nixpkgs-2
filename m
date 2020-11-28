From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dlang toolchain update
Date: Sat, 28 Nov 2020 17:37:48 +0000
Message-ID: <99392.c735262742@nixpkgs.nixlore.dev>
In-Reply-To: <99392@nixpkgs.nixlore.dev>
References: <99392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99392#issuecomment-735262742
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please put the three updates in three separate commits and also fix the merge conflict.

LDC is already updated, so no need for that
As for DMD, the Tilix failure is cryptic enough that I lost motivation trying to hunt for it. I'll just skip updating DMD at least for now.
But I can still update DUB. Reboot here: #105269
