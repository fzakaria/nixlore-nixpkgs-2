From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix pkgsMusl
Date: Thu, 06 Apr 2023 09:54:25 +0000
Message-ID: <224947.c1498793090@nixpkgs.nixlore.dev>
In-Reply-To: <224947@nixpkgs.nixlore.dev>
References: <224947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224947#issuecomment-1498793090
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it turns out this can be separated from https://github.com/NixOS/nixpkgs/pull/224945 , which is what causes the rebuilds.

Verifying that it still works...
