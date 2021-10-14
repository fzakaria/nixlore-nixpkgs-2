From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libadwaita: 1.0.0-alpha.2 -> 1.0.0.alpha.3
Date: Thu, 14 Oct 2021 16:12:08 +0000
Message-ID: <141299.c943506220@nixpkgs.nixlore.dev>
In-Reply-To: <141299@nixpkgs.nixlore.dev>
References: <141299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141299#issuecomment-943506220
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to work for the tests:

I applied the patch but didn't add `glib` to `buildInputs` since that doesn't seem to be necessary.
