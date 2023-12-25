From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: blivet: init at 3.8.1
Date: Mon, 25 Dec 2023 09:40:08 +0000
Message-ID: <260572.c1868891481@nixpkgs.nixlore.dev>
In-Reply-To: <260572@nixpkgs.nixlore.dev>
References: <260572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260572#issuecomment-1868891481
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jfvillablanca I got it working (before I saw your PR), here:
> 
> [master...CyberShadow:nixpkgs:pull-20231224-104834](https://github.com/NixOS/nixpkgs/compare/master...CyberShadow:nixpkgs:pull-20231224-104834)
> 
> ~I am now stuck at `gi.repository.GLib.GError: gtk-icon-theme-error-quark: Icon 'edit-delete-symbolic' not present in theme Adwaita (0)` in `blivet-gui`~ (fixed that problem now), and [this problem](https://github.com/storaged-project/blivet/issues/1186) makes it difficult to debug.

Thanks for working on this. I haven't had the opportunity to revisit this issue. If your PR gets merged, I'll close this PR draft
