From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: init at 0.0.1
Date: Tue, 04 Jan 2022 21:37:20 +0000
Message-ID: <153496.rc778404682@nixpkgs.nixlore.dev>
In-Reply-To: <153496.patch.3951393fe99d@nixpkgs.nixlore.dev>
References: <153496@nixpkgs.nixlore.dev> <153496.patch.3951393fe99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153496#discussion_r778404682
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/obb.nix b/pkgs/development/interpreters/clojure/obb.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +
> +  meta = with lib; {
> +    description = "Ad-hoc ClojureScript scripting of Mac applications via Apple's Open Scripting Architecture";
> +    homepage = "https://github.com/babashka/obb";
> +    license = licenses.epl10;
> +    maintainers = with maintainers; [
> +      thiagokokada

I don't have a Mac so I am not interested in maintaining this package, sorry.
```suggestion
```
