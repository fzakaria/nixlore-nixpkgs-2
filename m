From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 22.05
Date: Mon, 09 May 2022 12:19:59 +0000
Message-ID: <172160.c1121027051@nixpkgs.nixlore.dev>
In-Reply-To: <172160@nixpkgs.nixlore.dev>
References: <172160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172160#issuecomment-1121027051
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I restarted some, but [that scipy build](https://hydra.nixos.org/build/174843070) failed many times in a row so there it doesn't seem to make sense.  I'd suggest to try skipping tests that do similar problems.  EDIT: https://github.com/NixOS/nixpkgs/issues/170143
