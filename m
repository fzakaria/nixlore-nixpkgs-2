From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs run from nix develop cannot launch terminal or extensions with binaries
Date: Fri, 19 Aug 2022 01:46:47 +0000
Message-ID: <169464.c1220149059@nixpkgs.nixlore.dev>
In-Reply-To: <169464@nixpkgs.nixlore.dev>
References: <169464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169464#issuecomment-1220149059
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce this and the terminal works fine with a recent nixpkgs unstable pin:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11.20220814.b02538b`
 - nixpkgs rev: 5efc8ca954272c4376ac929f4c5ffefcc20551d5
