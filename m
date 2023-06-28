From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] diffutils: 3.9 -> 3.10
Date: Wed, 28 Jun 2023 09:36:52 +0000
Message-ID: <233306.c1611087329@nixpkgs.nixlore.dev>
In-Reply-To: <233306@nixpkgs.nixlore.dev>
References: <233306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233306#issuecomment-1611087329
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only on aarch64.  Probably because aarch64-musl is still using an ancient bootstrap, but I haven't investigated yet.
