From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uboot-builder: allow setting specific dtb
Date: Sun, 19 Jun 2022 19:20:18 +0000
Message-ID: <169297.r1011558211@nixpkgs.nixlore.dev>
In-Reply-To: <169297@nixpkgs.nixlore.dev>
References: <169297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169297#pullrequestreview-1011558211
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Device-tree specifications and blobs are known to break on updates so being able to use your own (hopefully known-to-work) file is definitely useful.
