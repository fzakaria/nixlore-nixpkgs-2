From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: disable tests broken on aarch64-darwin
Date: Mon, 02 Aug 2021 14:34:58 +0000
Message-ID: <132422.c891078820@nixpkgs.nixlore.dev>
In-Reply-To: <132422@nixpkgs.nixlore.dev>
References: <132422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132422#issuecomment-891078820
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a way of testing on a real aarch64-darwin; the best I can do is to merge.  (But I was able to simulate the test errors locally by reconfiguring LMDB.)
