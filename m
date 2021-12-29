From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugdom: init at 1.3.1
Date: Wed, 29 Dec 2021 21:03:45 +0000
Message-ID: <152454.c1002775403@nixpkgs.nixlore.dev>
In-Reply-To: <152454@nixpkgs.nixlore.dev>
References: <152454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152454#issuecomment-1002775403
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, one of my suggestions had whitespace where there shouldn't be any. :sweat:

Between `buildInputs` and `nativeBuildInputs`, the whitespace on the blank line needs to be removed:

![Bildschirmfoto von 2021-12-29 22-02-05](https://user-images.githubusercontent.com/23431373/147703180-863b10bd-1fa2-4b91-8b1a-e2a99967c595.png)
