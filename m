From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Add rfc42 settings option
Date: Fri, 21 Jul 2023 21:02:04 +0000
Message-ID: <244626.c1646236006@nixpkgs.nixlore.dev>
In-Reply-To: <244626@nixpkgs.nixlore.dev>
References: <244626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244626#issuecomment-1646236006
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not in favor of this.

Most end-users should mainly interact with Caddy via Caddyfile.
I'd argue, this change suggests, that the json config is preferred.
Which it isn't :(
