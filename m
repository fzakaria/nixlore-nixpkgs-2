From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: add systementry sessionmanagement patch
Date: Sun, 04 Oct 2020 20:26:40 +0000
Message-ID: <99582.c703311353@nixpkgs.nixlore.dev>
In-Reply-To: <99582@nixpkgs.nixlore.dev>
References: <99582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99582#issuecomment-703311353
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The launcher is fixed, but the lock screen is not fixed. I guess that we need a patch to `kscreenlocker`, too.
