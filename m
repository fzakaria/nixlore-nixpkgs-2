From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools-cross: fix typo which prevents hydra eval
Date: Thu, 31 Mar 2022 03:44:22 +0000
Message-ID: <165733.c1084042182@nixpkgs.nixlore.dev>
In-Reply-To: <165733@nixpkgs.nixlore.dev>
References: <165733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165733#issuecomment-1084042182
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Narrowed it down to [this](https://github.com/NixOS/nixpkgs/issues/166481#issuecomment-1084039761).

If somebody could kick Hydra in the appropriate way to force a rebuild I would appreciate it.
