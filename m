From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: allow ExecStartPre additions
Date: Thu, 09 Feb 2023 01:33:40 +0000
Message-ID: <215407.c1423483693@nixpkgs.nixlore.dev>
In-Reply-To: <215407@nixpkgs.nixlore.dev>
References: <215407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215407#issuecomment-1423483693
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this guarantee that a user-specified `ExecStartPre` is inserted after the one coming from the NixOS module?
