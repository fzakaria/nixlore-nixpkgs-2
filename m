From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel: fix eval
Date: Wed, 22 Feb 2023 01:33:38 +0000
Message-ID: <217591.c1439312924@nixpkgs.nixlore.dev>
In-Reply-To: <217591@nixpkgs.nixlore.dev>
References: <217591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217591#issuecomment-1439312924
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, why does this cause rebuilds? You'd think the assertions and/or `broken` would stop the packages from being built either way...?
