From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: init at 3.33.1
Date: Mon, 05 Apr 2021 04:44:26 +0000
Message-ID: <108512.c813178476@nixpkgs.nixlore.dev>
In-Reply-To: <108512@nixpkgs.nixlore.dev>
References: <108512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108512#issuecomment-813178476
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like calling the per-platform files in a let-expression makes them impossible to override (AFAIK).
