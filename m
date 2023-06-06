From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acme-dns: init at 1.0; nixos/acme-dns: init; nixos/acme-dns: init
Date: Tue, 06 Jun 2023 22:26:18 +0000
Message-ID: <234207.c1579538334@nixpkgs.nixlore.dev>
In-Reply-To: <234207@nixpkgs.nixlore.dev>
References: <234207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234207#issuecomment-1579538334
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's possible (and simple enough) to use acme-dns to replace the BIND-based workflow, then I think it would be nice to document how to do that, at least as an alternative.

However I am not familiar with the process at all; it seems like you might also need to use [acme-dns-client](https://github.com/acme-dns/acme-dns-client)?
