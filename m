From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler is not being fetched from the cache and the compilation fails
Date: Wed, 04 May 2022 22:01:25 +0000
Message-ID: <169729.c1117975546@nixpkgs.nixlore.dev>
In-Reply-To: <169729@nixpkgs.nixlore.dev>
References: <169729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169729#issuecomment-1117975546
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@calbrecht Honestly I have no idea. I know there were some idiosyncrasies with  the `spirv-tools` and linking. See here; https://github.com/KhronosGroup/SPIRV-Tools/issues/3214. But since I didn't see this issue I don't really know why it happened. I would have to investigate myself.
