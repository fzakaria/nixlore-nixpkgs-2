From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: fix backward multiple outputs conditional
Date: Mon, 22 Jun 2020 10:39:49 +0000
Message-ID: <91277.c647435579@nixpkgs.nixlore.dev>
In-Reply-To: <91277@nixpkgs.nixlore.dev>
References: <91277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91277#issuecomment-647435579
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, fixing this might be affecting many packages and thus break some things due to the move... but I suppose we do want it anyway.
