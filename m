From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.video-thumbextractor: update to unstable and switch to ffmpeg_4
Date: Sat, 22 May 2021 07:06:56 +0000
Message-ID: <123881.c846366252@nixpkgs.nixlore.dev>
In-Reply-To: <123881@nixpkgs.nixlore.dev>
References: <123881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123881#issuecomment-846366252
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @jonringer you can add `nginxModules.thumbextractor-video` to either `nginxMainline` or `nginxStable` in `all-packages.nix` and build it.
