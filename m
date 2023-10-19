From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nccl-2.18.5` build failure on x86_64-linux as of `c236073d`
Date: Thu, 19 Oct 2023 20:12:09 +0000
Message-ID: <252658.c1771638568@nixpkgs.nixlore.dev>
In-Reply-To: <252658@nixpkgs.nixlore.dev>
References: <252658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252658#issuecomment-1771638568
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error is: `stderr: ptxas fatal   : Internal error: writing file`

Seems the Github Action ran out of disk space
