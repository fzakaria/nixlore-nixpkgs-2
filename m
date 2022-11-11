From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lirc: 0.10.1 -> 0.10.2
Date: Fri, 11 Nov 2022 07:00:17 +0000
Message-ID: <200558.c1311302660@nixpkgs.nixlore.dev>
In-Reply-To: <200558@nixpkgs.nixlore.dev>
References: <200558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200558#issuecomment-1311302660
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can prepare a fix for #200566 based on this PR, which will move `pkg-config` from `depsBuildBuild` to `nativeBuildInputs`.
