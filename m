From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwtwidgets: remove builder.sh
Date: Sat, 20 Nov 2021 21:33:04 +0000
Message-ID: <146755.r811861139@nixpkgs.nixlore.dev>
In-Reply-To: <146755@nixpkgs.nixlore.dev>
References: <146755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146755#pullrequestreview-811861139
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you're going to update the derivations, please migrate from `name` to `pname+version`.
