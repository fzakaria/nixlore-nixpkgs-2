From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: add upstream patch to fix issue with parallel use of dlltool
Date: Thu, 12 May 2022 10:49:28 +0000
Message-ID: <172617.c1124843650@nixpkgs.nixlore.dev>
In-Reply-To: <172617@nixpkgs.nixlore.dev>
References: <172617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172617#issuecomment-1124843650
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm it fixes the wine issue I was seeing; retargeted to staging.
EDIT: Apologies for the reviewer spam; I rebased the commit locally first without changing the target on GitHub :(
