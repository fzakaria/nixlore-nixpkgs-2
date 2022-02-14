From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-desktop: remove duplicate desktop item
Date: Mon, 14 Feb 2022 16:11:30 +0000
Message-ID: <159673.c1039271429@nixpkgs.nixlore.dev>
In-Reply-To: <159673@nixpkgs.nixlore.dev>
References: <159673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159673#issuecomment-1039271429
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This won't work because the package doesn't build Trilium from source (you applied the patch to the server application).

You're absolutely right. Strangely enough, it worked when testing it. Perhaps the patch is not needed at all anymore.
I'll check and come back with an answer.
