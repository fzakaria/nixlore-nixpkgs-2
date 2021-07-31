From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: remove references to dmd-bootstrap
Date: Sat, 31 Jul 2021 11:17:50 +0000
Message-ID: <111525.c890332745@nixpkgs.nixlore.dev>
In-Reply-To: <111525@nixpkgs.nixlore.dev>
References: <111525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111525#issuecomment-890332745
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example rustc has a flag `--remap-path-prefix=/build=/` that is used to prevent build path references in the build output. Does dmd has a similar flag?
