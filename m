From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Staging next
Date: Sun, 25 Oct 2020 22:49:47 +0000
Message-ID: <101207.c716225452@nixpkgs.nixlore.dev>
In-Reply-To: <101207@nixpkgs.nixlore.dev>
References: <101207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101207#issuecomment-716225452
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively trash this PR, rewind staging-next to the last commit before this mess, merge from master and then cherry-pick the commits from this PR and overwrite the history of staging-next with that. That way we get to keep the proper commit data.
