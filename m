From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 17:08:45 +0000
Message-ID: <133542.r1822053259@nixpkgs.nixlore.dev>
In-Reply-To: <133542@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#pullrequestreview-1822053259
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Should we use `mkDefault` for all DEs, rather than somewhat arbitrarily deciding that some of them don't need it?

LGTM as is, I'm just curious about that one question.

Reviewed-by: ambroisie <ambroisie@users.noreply.github.com>
