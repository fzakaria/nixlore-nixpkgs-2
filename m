From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Sat, 30 Oct 2021 17:07:23 +0000
Message-ID: <142602.c955494880@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-955494880
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved scdoc to depsBuildBuild instead of having it in both nativeBuildInputs and buildInputs in sway
