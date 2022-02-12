From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-desktop: remove duplicate desktop item
Date: Sat, 12 Feb 2022 22:30:46 +0000
Message-ID: <159673.r880895927@nixpkgs.nixlore.dev>
In-Reply-To: <159673@nixpkgs.nixlore.dev>
References: <159673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159673#pullrequestreview-880895927
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This won't work because the package doesn't build Trilium from source (you applied the patch to the server application).
