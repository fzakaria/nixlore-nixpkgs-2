From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: 1.7.0 -> 1.7.8
Date: Thu, 28 Oct 2021 11:29:58 +0000
Message-ID: <143176.c953757099@nixpkgs.nixlore.dev>
In-Reply-To: <143176@nixpkgs.nixlore.dev>
References: <143176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143176#issuecomment-953757099
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The version of tdlib ist really arbitrary. I think we should switch their versioning to unstable or keep using tags. All the other versions are random commits after the version number got bumped and don't really follow semantic at all.

They don’t tag the minor version，the tags not updated for almost a year，the software version is too old。
Maybe use commit like [Update version to 1.7.8.](https://github.com/tdlib/td/commit/a7dcbe8c18938c67d35dee6da7782851e3b5ec4b) is a better way
