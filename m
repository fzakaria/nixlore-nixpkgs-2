From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: init at 0.8.0.0
Date: Fri, 04 Nov 2022 02:30:32 +0000
Message-ID: <199442.c1302879326@nixpkgs.nixlore.dev>
In-Reply-To: <199442@nixpkgs.nixlore.dev>
References: <199442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199442#issuecomment-1302879326
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides that I haven‘t done anything about M1, yet.

I believe it should just work.

EDIT: For intel mac (which I do not own to test), we want to remove the "broken" flag for `pkgs.stork`.
