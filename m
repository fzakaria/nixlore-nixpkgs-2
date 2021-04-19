From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seren: init at 0.0.21
Date: Mon, 19 Apr 2021 00:15:36 +0000
Message-ID: <119837.rc615480890@nixpkgs.nixlore.dev>
In-Reply-To: <119837.patch.fdc157bc3fa6@nixpkgs.nixlore.dev>
References: <119837@nixpkgs.nixlore.dev> <119837.patch.fdc157bc3fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119837#discussion_r615480890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/seren/default.nix b/pkgs/applications/networking/instant-messengers/seren/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      Seren is a simple VoIP program based on the Opus codec
> +      that allows you to create a voice conference from the terminal, with up to 10
> +      participants, without having to register accounts, exchange emails, or add
> +      people to contact lists. All you need to join an existing conference is the
> +      host name or IP address of one of the participants.
> +    '';
> +    homepage = "http://holdenc.altervista.org/seren/";
> +    changelog = "http://holdenc.altervista.org/seren/";

Why do they not support https?
