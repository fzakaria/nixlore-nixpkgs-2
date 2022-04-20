From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 20 Apr 2022 00:30:39 +0000
Message-ID: <158486.c1103298110@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1103298110
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry only just saw this PR :/. Since apptainer is the successor to singularity, perhaps we should have a nixos `programs.apptainer`. There is also `singularity-tools` to consider, we could likewise introduce an `apptainer-tools`. 

Apptainer 1.0.1 is now released.
