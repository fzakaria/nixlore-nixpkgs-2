From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synth: fix build on darwin
Date: Fri, 05 Nov 2021 12:06:56 +0000
Message-ID: <144699.c961841203@nixpkgs.nixlore.dev>
In-Reply-To: <144699@nixpkgs.nixlore.dev>
References: <144699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144699#issuecomment-961841203
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated synth and attempted to fix darwin build on staging and it is in staging-next now

https://github.com/NixOS/nixpkgs/blob/staging-next/pkgs/tools/misc/synth/default.nix

I am running a build to see if it builds on x86_64-darwin, if it doesn't, fixes should probably be submitted to staging-next too
