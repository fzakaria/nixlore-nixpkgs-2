From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-lsp: use buildGoModule
Date: Mon, 06 Jun 2022 21:43:02 +0000
Message-ID: <176616.r997281759@nixpkgs.nixlore.dev>
In-Reply-To: <176616@nixpkgs.nixlore.dev>
References: <176616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176616#pullrequestreview-997281759
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please specify a hash for vendorSha256. Do this for all the PRs you've created in the past couple of days.

I am not going to manually go through all of your PRs with a similar change and review them to add a hash. This hash isn't *needed* but highly recommended to avoid having unreproducibile builds.

Tagging @aaronjheng since they seem to be doing a similar thing right now.
