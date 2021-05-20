From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubernetes does not allow other runtimes than docker
Date: Thu, 20 May 2021 07:24:19 +0000
Message-ID: <114247.c844793668@nixpkgs.nixlore.dev>
In-Reply-To: <114247@nixpkgs.nixlore.dev>
References: <114247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114247#issuecomment-844793668
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The official CRI of Kubernetes is [CRI-O](https://cri-o.io/). 

To be fair, there is also containerd as alternative to mention.

> There's already a nixpkg for CRI-O so it would be great if there was native support, or better yet having it as the default.

Yeah, I was working on it but then got side tracked. :upside_down_face:
