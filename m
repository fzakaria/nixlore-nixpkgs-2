From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj5320dw{lpr,cupswrapper}: init at 3.0.1-1
Date: Sat, 16 Oct 2021 19:13:32 +0000
Message-ID: <141813.rc730301768@nixpkgs.nixlore.dev>
In-Reply-To: <141813.patch.ed73bec1f980@nixpkgs.nixlore.dev>
References: <141813@nixpkgs.nixlore.dev> <141813.patch.ed73bec1f980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141813#discussion_r730301768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6915,6 +6915,12 @@
>      githubId = 65531;
>      name = "Mario Rodas";
>    };
> +  martfont = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
