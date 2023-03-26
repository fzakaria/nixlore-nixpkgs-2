From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Sun, 26 Mar 2023 18:59:08 +0000
Message-ID: <222939.rc1148619635@nixpkgs.nixlore.dev>
In-Reply-To: <222939.rc1148476947@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev> <222939.rc1148476947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1148619635
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -332,6 +332,11 @@ in mkLicense lset) ({
>      fullName = "Common Public License 1.0";
>    };
>  
> +  csl = {
> +    fullName = "Cooperative Software License";

That's also how we understand it, so as far as I can find, redistribution is allowed as long as there is indeed no commercial advantage.
