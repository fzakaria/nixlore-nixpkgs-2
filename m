From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Tue, 13 Sep 2022 10:27:52 +0000
Message-ID: <188187.c1245213466@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1245213466
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also looks like Vulkan is not functional either. I only have an OpenGL option. IIrc Cemu bundles it's own Vulkan headers as submodule and probably cannot find them during build time.
