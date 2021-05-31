From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: clean up cross-compilation logic
Date: Mon, 31 May 2021 09:56:43 +0000
Message-ID: <124417.c851374156@nixpkgs.nixlore.dev>
In-Reply-To: <124417@nixpkgs.nixlore.dev>
References: <124417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124417#issuecomment-851374156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes indeed, thanks! Doing something like this works: [CaptainSpof/dotfiles@ad425fd](https://github.com/CaptainSpof/dotfiles/commit/ad425fd47ed87c0fa442b2c81ea41135fbff5cdd)

This should be solved by a fixShebang on the file.
