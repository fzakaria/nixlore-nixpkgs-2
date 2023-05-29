From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: dynamic user + defaults
Date: Mon, 29 May 2023 13:59:19 +0000
Message-ID: <234498.c1567173920@nixpkgs.nixlore.dev>
In-Reply-To: <234498@nixpkgs.nixlore.dev>
References: <234498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234498#issuecomment-1567173920
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I am a bit surprised that you decided to merge this even though the review process was not completed (this PR has not been approved by a reviewer yet). Given that it visibly is a breaking change for existing users, I feel that we should maybe revert it for now before we can come up with a solution that is not breaking people setup.
