From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: fix missing icons (librsvg)
Date: Fri, 09 Oct 2020 15:36:11 +0000
Message-ID: <98116.c706252031@nixpkgs.nixlore.dev>
In-Reply-To: <98116@nixpkgs.nixlore.dev>
References: <98116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98116#issuecomment-706252031
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically I had to patch `AppRun` to remove some `gdk-pixbuf` related stuff.
