From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 07 Jun 2020 07:41:23 +0000
Message-ID: <89388.c640171944@nixpkgs.nixlore.dev>
In-Reply-To: <89388@nixpkgs.nixlore.dev>
References: <89388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89388#issuecomment-640171944
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating autogen and applying patches from Debian fixed that build for me (743a8a80b) &ndash; maybe thanks to using newer guile as dependency.  So... shall we hope that the minor update doesn't make things worse and push it to staging-next?
