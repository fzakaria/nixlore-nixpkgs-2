From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwtdragdrop: remove builder.sh
Date: Sat, 20 Nov 2021 21:34:28 +0000
Message-ID: <146754.r811861222@nixpkgs.nixlore.dev>
In-Reply-To: <146754@nixpkgs.nixlore.dev>
References: <146754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146754#pullrequestreview-811861222
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you're going to update the derivation, please migrate from `name` to `pname+version`.
