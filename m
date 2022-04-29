From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.boot.biosUsb.x86_64-linux fails on hydra: "cpage out of range (5)"
Date: Fri, 29 Apr 2022 20:49:23 +0000
Message-ID: <170803.c1113714964@nixpkgs.nixlore.dev>
In-Reply-To: <170803@nixpkgs.nixlore.dev>
References: <170803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170803#issuecomment-1113714964
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even in the past weeks the job has been failing occasionally.  I usually don't even look into the log anymore unless it failed twice.  Locally I don't get an error on the same commit.  Once Hydra's queue runner gets fixed, we'll see if it succeeds.
