From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refresh instance metadata on boot
Date: Sun, 22 Nov 2020 00:57:03 +0000
Message-ID: <104456.r536020353@nixpkgs.nixlore.dev>
In-Reply-To: <104456@nixpkgs.nixlore.dev>
References: <104456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104456#pullrequestreview-536020353
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this doesn't change anything about how we support NixOps, right? If there was userdata for a nixops-managed host, this has the same semantics -- just it'd fetch newer metadata on boot?
