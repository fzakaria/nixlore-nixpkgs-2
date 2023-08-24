From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter-all: init a package to build all Jupyter kernels
Date: Thu, 24 Aug 2023 08:51:39 +0000
Message-ID: <247428.c1691278032@nixpkgs.nixlore.dev>
In-Reply-To: <247428@nixpkgs.nixlore.dev>
References: <247428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247428#issuecomment-1691278032
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another function would be to make sure the different kernels get built and end up in the NixOS cache for users to download. Some of the kernels are nontrivial applications in their own right.
