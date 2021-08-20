From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Fri, 20 Aug 2021 06:11:02 +0000
Message-ID: <134215.c902457117@nixpkgs.nixlore.dev>
In-Reply-To: <134215@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-902457117
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this error broke really lots of things.  It will be reverted if not fixed quickly.  Example failures: https://hydra.nixos.org/eval/1697428
