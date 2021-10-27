From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: init at 1.5.1
Date: Wed, 27 Oct 2021 20:51:10 +0000
Message-ID: <143160.rc737837174@nixpkgs.nixlore.dev>
In-Reply-To: <143160.patch.5b3e4e540843@nixpkgs.nixlore.dev>
References: <143160@nixpkgs.nixlore.dev> <143160.patch.5b3e4e540843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143160#discussion_r737837174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Create and manage multiple choice questionnaires with automated marking.";
> +    longDescription = ''
> +            Create, manage and mark multiple-choice questionnaires.
> +            auto-multiple-choice features automated or manual formatting with
> +            LaTeX, shuffling of questions and answers and automated marking using
> +            Optical Mark Recognition.

```suggestion
      Create, manage and mark multiple-choice questionnaires.
      auto-multiple-choice features automated or manual formatting with
      LaTeX, shuffling of questions and answers and automated marking using
      Optical Mark Recognition.
```
