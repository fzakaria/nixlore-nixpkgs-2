From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflow/reviewdog: Add shellcheck GitHub Action
Date: Thu, 03 Dec 2020 10:12:47 +0000
Message-ID: <105641.c737828656@nixpkgs.nixlore.dev>
In-Reply-To: <105641@nixpkgs.nixlore.dev>
References: <105641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105641#issuecomment-737828656
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If its not possible to instruct it to avoid these substitutions I think we should just stick with or convert to using shellcheck in derivations.
