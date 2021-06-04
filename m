From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 0.3.1 -> 0.5.0
Date: Fri, 04 Jun 2021 08:10:13 +0000
Message-ID: <125622.c854468105@nixpkgs.nixlore.dev>
In-Reply-To: <125622@nixpkgs.nixlore.dev>
References: <125622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125622#issuecomment-854468105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably backport this to stable, signatures made before the 0.4.0 are not compatible with the signature made after so it might be an annoyance in the future.

that also means anyone using the tool right now couldn't use it after the update.
