From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] birdtray: fix qttranslations path
Date: Tue, 16 Jun 2020 08:06:12 +0000
Message-ID: <90585.c644605119@nixpkgs.nixlore.dev>
In-Reply-To: <90585@nixpkgs.nixlore.dev>
References: <90585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90585#issuecomment-644605119
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, builds and runs.
I just tried the version without the fix (`/nix/store/q85idskz8qizkyxxrghcf66fy5nija0w-birdtray-1.8.1`) and `env LC_ALL=de birdtray` correctly works and shows translations too?
