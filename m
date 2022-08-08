From: "Ferdi265" <Ferdi265@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipectl: 0.3.0 -> 0.4.1
Date: Mon, 08 Aug 2022 23:13:25 +0000
Message-ID: <183735.c1208712387@nixpkgs.nixlore.dev>
In-Reply-To: <183735@nixpkgs.nixlore.dev>
References: <183735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183735#issuecomment-1208712387
X-GitHub-Login: Ferdi265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Same as with wl-mirror (#184137), pipectl also got man pages in the latest version. There is no other change in the package other than the man pages, so please don't release this without them.

I'll create a similar patch to how I updated wl-mirror (adding scdoc and enabling documentation installs) tomorrow morning.
