From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Tue, 21 Sep 2021 18:38:34 +0000
Message-ID: <135778.rc713321006@nixpkgs.nixlore.dev>
In-Reply-To: <135778.patch.41801e346d01@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.patch.41801e346d01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r713321006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/etag.id b/pkgs/development/web/rover/etag.id
> @@ -0,0 +1 @@
> +a7252784c3d195f1ffec315fb8b1481cfba06c7943fe9020ab8df2aafd4d479e

Why do we need to write that into a file? Why not just use a var?
