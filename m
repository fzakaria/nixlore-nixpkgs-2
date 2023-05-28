From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cantor: fix linking libR.so and add patch which fixes issue with nix-installed julia
Date: Sun, 28 May 2023 22:04:23 +0000
Message-ID: <234479.c1566280189@nixpkgs.nixlore.dev>
In-Reply-To: <234479@nixpkgs.nixlore.dev>
References: <234479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234479#issuecomment-1566280189
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 



> outside of this PR from R, the path for julia is also not detected. even though julia was installed.
> 
> > Some requirements are not fulfilled: The path to Julia specified in the application settings must point directly to the executable. Symlinks are not allowed. Please provide the correct path in the application settings and try again.
> 
> do i have to create a new issue?

No, I'll fix it one time
