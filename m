From: "uhthomas" <uhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubernetes does not allow other runtimes than docker
Date: Wed, 19 May 2021 22:27:44 +0000
Message-ID: <114247.c844539363@nixpkgs.nixlore.dev>
In-Reply-To: <114247@nixpkgs.nixlore.dev>
References: <114247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114247#issuecomment-844539363
X-GitHub-Login: uhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, just commenting here as this is relevant to a project I'm working on.

The official CRI of Kubernetes is [CRI-O](https://cri-o.io/). There's already a nixpkg for CRI-O so it would be great if there was native support, or better yet having it as the default.
