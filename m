From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 3.0.5 -> 3.0.7
Date: Tue, 01 Nov 2022 15:42:49 +0000
Message-ID: <198999.c1298729999@nixpkgs.nixlore.dev>
In-Reply-To: <198999@nixpkgs.nixlore.dev>
References: <198999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198999#issuecomment-1298729999
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing we need to solve before merging, as our BSD support is close to none, but the patch previously didn't drop the BSD parts and now it does.  (doesn't seem intentional)
