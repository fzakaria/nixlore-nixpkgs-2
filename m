From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: allow changing logType
Date: Fri, 28 Oct 2022 06:42:37 +0000
Message-ID: <198142.c1294532353@nixpkgs.nixlore.dev>
In-Reply-To: <198142@nixpkgs.nixlore.dev>
References: <198142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198142#issuecomment-1294532353
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious: what's the use-case behind that? With `syslog` we simply get everything in the journal of `phpfpm` which seems perfectly fine to me.
