From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] R 4.2.0
Date: Tue, 17 May 2022 10:54:52 +0000
Message-ID: <171597.c1128722739@nixpkgs.nixlore.dev>
In-Reply-To: <171597@nixpkgs.nixlore.dev>
References: <171597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171597#issuecomment-1128722739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I canceled your current evaluation on Hydra, as `staging-next` just merged to `master`, so the binaries would be "obsolete".  You can merge master or rebase.

Just in case, also beware that 22.05 is being stabilized now: https://github.com/NixOS/nixpkgs/issues/165792
