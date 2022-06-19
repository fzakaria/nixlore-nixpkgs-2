From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "graalvmXX-ce: use a patched version of zlib"
Date: Sun, 19 Jun 2022 06:56:42 +0000
Message-ID: <178209.c1159632745@nixpkgs.nixlore.dev>
In-Reply-To: <178209@nixpkgs.nixlore.dev>
References: <178209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178209#issuecomment-1159632745
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example this fixes `zprint` build which failed with
> Reversed (or previously applied) patch detected!
