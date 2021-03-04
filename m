From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urserver: 3.6.0.745 -> 3.9.0.2465
Date: Thu, 04 Mar 2021 22:35:52 +0000
Message-ID: <114727.c790993683@nixpkgs.nixlore.dev>
In-Reply-To: <114727@nixpkgs.nixlore.dev>
References: <114727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114727#issuecomment-790993683
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have to be a bit careful since the `buildInputs` paths are added at runtime, but it seems to work still.
