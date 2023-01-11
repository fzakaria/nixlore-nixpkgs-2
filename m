From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.json-stream: 1.5.1 -> 2.1.1
Date: Wed, 11 Jan 2023 02:41:34 +0000
Message-ID: <210141.rc1066523173@nixpkgs.nixlore.dev>
In-Reply-To: <210141.rc1066514410@nixpkgs.nixlore.dev>
References: <210141@nixpkgs.nixlore.dev> <210141.rc1066514410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210141#discussion_r1066523173
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A faster tokenizer for the json-stream Python library";
> +    homepage = "https://github.com/smheidrich/py-json-stream-rs-tokenizer";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ winter ];
> +  };
> +}

Thanks!
