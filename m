From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: add patches for many related CVEs
Date: Tue, 21 Feb 2023 22:05:48 +0000
Message-ID: <217557.c1439150854@nixpkgs.nixlore.dev>
In-Reply-To: <217557@nixpkgs.nixlore.dev>
References: <217557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217557#issuecomment-1439150854
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I just needed to include the tiffcrop portion from https://gitlab.com/libtiff/libtiff/-/commit/d63de61b1ec3385f6383ef9a1f453e4b8b11d536
