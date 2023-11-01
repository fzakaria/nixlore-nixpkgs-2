From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MVAPICH segfaults Scalapack
Date: Wed, 01 Nov 2023 10:02:59 +0000
Message-ID: <258599.c1788700127@nixpkgs.nixlore.dev>
In-Reply-To: <258599@nixpkgs.nixlore.dev>
References: <258599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258599#issuecomment-1788700127
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing on my workstation with ethernet. However, my main goal is to use it on our cluster with OmniPath as CP2K has memory leaks with OpenMPI for some types of calculations (e.g. constrained DFT QM/MM).
