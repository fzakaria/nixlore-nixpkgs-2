From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Mon, 25 Sep 2023 07:07:28 +0000
Message-ID: <247401.c1733048349@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1733048349
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging-next` is mainly waiting because of insufficient aarch64-linux builders, so I don't think we can afford to do those builds before merging.  But x86 were relatively free now so I triggered an eval with that.  Maybe this will catch the next `staging-next` anyway, "thanks" to the delays.
