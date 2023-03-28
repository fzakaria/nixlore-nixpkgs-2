From: "lewalkingdad" <lewalkingdad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.idea-ultimate - aarch64-linux
Date: Tue, 28 Mar 2023 04:55:41 +0000
Message-ID: <222947.c1486214829@nixpkgs.nixlore.dev>
In-Reply-To: <222947@nixpkgs.nixlore.dev>
References: <222947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222947#issuecomment-1486214829
X-GitHub-Login: lewalkingdad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I misreading this diff, or does this remove all of the `x86_64-darwin` info from `pkgs/applications/editors/jetbrains/versions.json`?

Good catch, I might have removed it inadvertently when I rebased onto master. I added it back,
