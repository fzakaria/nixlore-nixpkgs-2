From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kube3d missing arm platforms
Date: Mon, 08 Nov 2021 12:58:42 +0000
Message-ID: <144326.c963124949@nixpkgs.nixlore.dev>
In-Reply-To: <144326@nixpkgs.nixlore.dev>
References: <144326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144326#issuecomment-963124949
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the assets are binaries not source code

aarch64-linux already works 

for darwin we need to change the platforms.linux to platforms.unix
