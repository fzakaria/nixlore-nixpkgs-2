From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: don't depend on p7zip for build
Date: Sun, 14 Nov 2021 18:35:38 +0000
Message-ID: <145960.c968342115@nixpkgs.nixlore.dev>
In-Reply-To: <145960@nixpkgs.nixlore.dev>
References: <145960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145960#issuecomment-968342115
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> p7zip is not maintained anymore, it was last updated on 2017-08-28.

We use a fork of `p7zip` that actually seems more active than `unar`: https://github.com/jinfeihan57/p7zip
