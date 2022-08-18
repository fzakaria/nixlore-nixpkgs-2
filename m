From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 3.3.22 -> 3.3.24
Date: Thu, 18 Aug 2022 08:18:42 +0000
Message-ID: <186507.c1219177630@nixpkgs.nixlore.dev>
In-Reply-To: <186507@nixpkgs.nixlore.dev>
References: <186507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186507#issuecomment-1219177630
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you also get src hash mismatch on darwin?  (like Hydra; I don't have darwin)

When darwin is attempted first on the farm, the failure will also get cached into linux builds...
