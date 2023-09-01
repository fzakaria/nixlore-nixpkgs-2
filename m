From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/update-terraform-providers.yml: disable
Date: Fri, 01 Sep 2023 02:25:49 +0000
Message-ID: <252549.c1702024395@nixpkgs.nixlore.dev>
In-Reply-To: <252549@nixpkgs.nixlore.dev>
References: <252549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252549#issuecomment-1702024395
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't the trigger set to `on: push` by default?
This workflow runs for every push since this PR was merged.🙃
https://github.com/NixOS/nixpkgs/actions/workflows/update-terraform-providers.yml
