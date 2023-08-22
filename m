From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Tue, 22 Aug 2023 00:20:11 +0000
Message-ID: <245789.c1687232029@nixpkgs.nixlore.dev>
In-Reply-To: <245789@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#issuecomment-1687232029
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/commit/03e72e46cbbde146046bbc85fca41e90bcebad57 seems to have introduced a regression, affecting pytorchWithCuda&c:

this is also a good usecase for us having a GPU-enabled test suite 🤔
