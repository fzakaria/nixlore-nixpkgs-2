From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: add 4.15 version
Date: Tue, 14 Mar 2023 21:20:51 +0000
Message-ID: <121513.c1468861343@nixpkgs.nixlore.dev>
In-Reply-To: <121513@nixpkgs.nixlore.dev>
References: <121513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513#issuecomment-1468861343
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. My point is that 4.10 is completely broken on both release-22.11 (compile errors) and unstable (python2Packages.markdown is removed), and merging this PR results in at least an insecure but usable version.

Also, sorry for that merge commit, which is created without rebasing.
