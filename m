From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator profiling tools missing `perfparser`
Date: Sun, 26 Sep 2021 23:59:50 +0000
Message-ID: <107585.c927397652@nixpkgs.nixlore.dev>
In-Reply-To: <107585@nixpkgs.nixlore.dev>
References: <107585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107585#issuecomment-927397652
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For what it's worth, on a different distro I had this same problem which was resolved by installing elfutils-devel and then recompiling qt-creator. The build silently skips building this tool if this dependency is absent.

@loops would you be able to point me in the general direction of making this happen on NixOS?
