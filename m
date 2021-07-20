From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtiff: 4.2.0 -> 4.3.0; adopt
Date: Tue, 20 Jul 2021 09:18:56 +0000
Message-ID: <129687.c883238735@nixpkgs.nixlore.dev>
In-Reply-To: <129687@nixpkgs.nixlore.dev>
References: <129687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129687#issuecomment-883238735
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's hard to do this without an access to a builder for that platform, so I just made it use expression before this PR.  (in commit 07b9fef4703)  Hopefully someone will be able to clean it up later.
