From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.science-constants-dimensional: patch dependency requirements
Date: Sat, 08 May 2021 15:04:35 +0000
Message-ID: <122198.c835395510@nixpkgs.nixlore.dev>
In-Reply-To: <122198@nixpkgs.nixlore.dev>
References: <122198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122198#issuecomment-835395510
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full jail break is a nice tool, assuming compile&test is enough to verify compatibility most of the time. Small downside seems to be not always having an explicit list of broken bounds.

Updated PR to use configuration-common.nix
