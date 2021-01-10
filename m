From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: mark as broken or fix
Date: Sun, 10 Jan 2021 21:37:38 +0000
Message-ID: <108977.c757548151@nixpkgs.nixlore.dev>
In-Reply-To: <108977@nixpkgs.nixlore.dev>
References: <108977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108977#issuecomment-757548151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick check to find a patch for mxnet but couldn't find one. Maybe I overlooked it.

> python3Packages.cliff: remove version constraint on PrettyTable, add which to checkInputs (fix)

I am pretty sure I did that in some other PR already but we can also fix this with this PR.
