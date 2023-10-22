From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Sun, 22 Oct 2023 10:45:49 +0000
Message-ID: <253713.c1774059610@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1774059610
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs please keep it civil. It creates a bad atmosphere and also reduces the chances of finding a positive outcome.

Is anybody interested in writing an updater script? Something that pulls the latest bootstrap and pushes it into the tarballs bucket? The infra team can then deploy this along the channel updater script.
