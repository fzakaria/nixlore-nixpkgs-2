From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: 0.98.1 -> 0.99.4
Date: Wed, 01 Feb 2023 05:15:59 +0000
Message-ID: <212944.c1411481586@nixpkgs.nixlore.dev>
In-Reply-To: <212944@nixpkgs.nixlore.dev>
References: <212944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212944#issuecomment-1411481586
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may eval your package with `config.allowAliases` set to false (which nixpkgs-review does by default).
