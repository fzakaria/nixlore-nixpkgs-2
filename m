From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix LibraryExecutablesPath
Date: Sun, 29 May 2022 15:52:49 +0000
Message-ID: <175306.c1140476043@nixpkgs.nixlore.dev>
In-Reply-To: <175306@nixpkgs.nixlore.dev>
References: <175306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175306#issuecomment-1140476043
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like I should put libexec into $out.

That would require changes to the cmake patch and a few other places.
