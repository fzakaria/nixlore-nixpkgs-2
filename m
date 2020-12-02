From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Wed, 02 Dec 2020 01:24:57 +0000
Message-ID: <93365.rc533833980@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc533635105@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc533635105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r533833980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/init.nix b/pkgs/applications/editors/spacevim/init.nix
> @@ -0,0 +1,44 @@
> +{

```suggestion
# The Nix expression is a 1:1 mapping of the spacevim toml config which you can find on their website: spacevim.org/quick-start-guide/#configuration

{
```

I think we should add something like this.
