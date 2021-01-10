From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80.extensions.oci8: 2.2.0 -> 3.0.1
Date: Sun, 10 Jan 2021 11:38:29 +0000
Message-ID: <108904.r564855134@nixpkgs.nixlore.dev>
In-Reply-To: <108904@nixpkgs.nixlore.dev>
References: <108904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108904#pullrequestreview-564855134
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm fine with these changes, but just want to mention for @aanderse that @r-ryantm won't do automatic updates of the package as long as there's more than one sha/version in a file. So to get automatic updates you would need to split it to leaf files.

But that's up to you if you want to do that :)

Reviewed-by: etu <etu@users.noreply.github.com>
