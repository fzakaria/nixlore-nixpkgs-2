From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Mon, 17 May 2021 23:18:17 +0000
Message-ID: <123298.c842704849@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-842704849
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice! this also unblocks packaging nyxt for darwin as well. I tried working on this a bit, there were some upstream patches I pulled from macports in this PR https://github.com/NixOS/nixpkgs/pull/116233/files, not sure if any of them are useful :)

I must say, looking at those patches I only understand a couple of them. I've been able to run my PR with Midori and Epiphany (after heavy patching). It allows to browse some sites, but there are quite a few rough edges.
