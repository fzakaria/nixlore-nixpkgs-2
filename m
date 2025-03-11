From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beat singularity-tools up to shape
Date: Tue, 11 Mar 2025 16:09:14 +0000
Message-ID: <177908.c2714916786@nixpkgs.nixlore.dev>
In-Reply-To: <177908@nixpkgs.nixlore.dev>
References: <177908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-2714916786
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I seems to lose track of this. What is siftool?

Well AFAIU apptainer (singularity? both? not sure, can't remember) uses this go library which comes with a more minimal CLI tool as well:

https://github.com/sylabs/sif/blob/bd743d5fdcfc41372cb45aea3521c206b5afc7af/pkg/siftool/new.go#L15
