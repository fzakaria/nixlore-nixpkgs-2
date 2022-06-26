From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: reintroduce patch disabling `SEEK_HOLE` in `cp` for darwin x86_64
Date: Sun, 26 Jun 2022 06:47:34 +0000
Message-ID: <179109.c1166431883@nixpkgs.nixlore.dev>
In-Reply-To: <179109@nixpkgs.nixlore.dev>
References: <179109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179109#issuecomment-1166431883
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand you right, this regression [has already reached](https://hydra.nixos.org/job/nixpkgs/trunk/coreutils.x86_64-darwin) nixpkgs master.
