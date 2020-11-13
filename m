From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-overlayfs: Propagate fuse3
Date: Fri, 13 Nov 2020 01:11:34 +0000
Message-ID: <103608.c726441624@nixpkgs.nixlore.dev>
In-Reply-To: <103608@nixpkgs.nixlore.dev>
References: <103608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103608#issuecomment-726441624
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some non-NixOS systems such as Ubuntu 18.04 LTS have fuse2 and not fuse3, so you have to add fuse3 as a runtime dependency.

Have you checked that this patch works on non-NixOS?
