From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.7.2 -> 1.7.3
Date: Wed, 16 Jun 2021 12:10:36 +0000
Message-ID: <127057.c862326297@nixpkgs.nixlore.dev>
In-Reply-To: <127057@nixpkgs.nixlore.dev>
References: <127057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127057#issuecomment-862326297
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vendorSha256 = null` is IIRC only needed when `vendor/` already exists and it doesn't exist anymore in 1.7.3.
