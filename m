From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added out-of-date package reports to github templates
Date: Thu, 15 Oct 2020 06:04:13 +0000
Message-ID: <100482.c708919334@nixpkgs.nixlore.dev>
In-Reply-To: <100482@nixpkgs.nixlore.dev>
References: <100482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100482#issuecomment-708919334
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is similar to what can be done in AUR and I like the idea.
We should add a checklist for the reporter to ensure that the reporter checked against a reasonably current nixpkgs (unstable) and maybe triage this against backporting requests.
We should also require the name as given by `nix search` so this can be funnelled to r-ryantm with the issue reporter assigned as reviewer for the created PR.
