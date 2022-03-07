From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Request PRs describe themselves
Date: Mon, 07 Mar 2022 20:08:43 +0000
Message-ID: <162790.rc821062926@nixpkgs.nixlore.dev>
In-Reply-To: <162790.rc819865171@nixpkgs.nixlore.dev>
References: <162790@nixpkgs.nixlore.dev> <162790.rc819865171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162790#discussion_r821062926
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -10,6 +10,10 @@ Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-
>  
>  ###### Motivation for this change

The original author wrote the commit message:

> I'm seeing a lot of PRs that only include the checklist, when the main thing I care about when I'm reviewing a PR is what the author was thinking when they decided to make the change.

ie thoughts before writing the change, whereas a description is summarizing after the change. That is a significant difference.

> currently it is mismatched with the added instructions.

Isn't this a feature, as we want people to think about what they can write?
