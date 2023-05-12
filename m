From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: `tls.loader` add acme support, add secrets option
Date: Fri, 12 May 2023 08:33:18 +0000
Message-ID: <230120.c1545381097@nixpkgs.nixlore.dev>
In-Reply-To: <230120@nixpkgs.nixlore.dev>
References: <230120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230120#issuecomment-1545381097
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@e1mo I used the approach in `services.firefox-syncserver.secrets` to load an environment file from a given path. Going to test it if its works
