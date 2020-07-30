From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: enable libpkix build
Date: Thu, 30 Jul 2020 14:48:09 +0000
Message-ID: <94188.c666417808@nixpkgs.nixlore.dev>
In-Reply-To: <94188@nixpkgs.nixlore.dev>
References: <94188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94188#issuecomment-666417808
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, this PR fixes my problem with `openconnect-sso` as well, which relies on `qtwebengine`. A big thank you to @ajs124, @vcunat, and everyone in the other related issues that jumped on this problem so quickly!
