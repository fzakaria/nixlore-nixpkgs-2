From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable BPF_UNPRIV_DEFAULT_OFF on 5.10 and later
Date: Fri, 14 Jan 2022 13:40:04 +0000
Message-ID: <154994.r852925307@nixpkgs.nixlore.dev>
In-Reply-To: <154994@nixpkgs.nixlore.dev>
References: <154994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154994#pullrequestreview-852925307
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Might want to check with an RM about backporting — this is the classic breaking change vs security tradeoff.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
