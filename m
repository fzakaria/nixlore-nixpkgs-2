From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include support for rootless container and user creation in oci-containers
Date: Fri, 12 Feb 2021 15:46:59 +0000
Message-ID: <112902.c778273229@nixpkgs.nixlore.dev>
In-Reply-To: <112902@nixpkgs.nixlore.dev>
References: <112902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112902#issuecomment-778273229
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But would it be a problem to have this only for Podman?
> 
> No, but no other options are only supported by one backend at the moment. Ideally we'd only have options compatible with both.
> 
> > Perhaps, Docker 20.10 supports rootless mode, despite having some limitations it seems usable.
> 
> That's news to me. Great!

I will try to run some tests here, are you okay with one user per container?
