From: "Gcenx" <Gcenx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Tue, 08 Mar 2022 15:51:31 +0000
Message-ID: <161522.rc821803891@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc821671693@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc821671693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r821803891
X-GitHub-Login: Gcenx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/darwin-moltenvk-compat.patch b/pkgs/misc/dxvk/darwin-moltenvk-compat.patch
> @@ -0,0 +1,59 @@
> +Source: https://github.com/Gcenx/MoltenVK/commit/1f268bd45f6c928784d7cb90dedce382895f10ae

@reckenrode nobody should ever use the custom MoltenVK/DXVK with CrossOver as that would invalidate all support tickets.
