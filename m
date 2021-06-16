From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.7.2 -> 1.7.3
Date: Wed, 16 Jun 2021 12:09:31 +0000
Message-ID: <127057.c862325620@nixpkgs.nixlore.dev>
In-Reply-To: <127057@nixpkgs.nixlore.dev>
References: <127057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127057#issuecomment-862325620
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing that seems odd to me was the fact that the vendorSha256 was set to null. Perhaps there was some kind of thing that made it not deterministic?
The PR looks good though.
