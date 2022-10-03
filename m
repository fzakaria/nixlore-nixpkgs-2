From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.25.2 -> 0.26.2
Date: Mon, 03 Oct 2022 16:14:11 +0000
Message-ID: <191899.c1265700266@nixpkgs.nixlore.dev>
In-Reply-To: <191899@nixpkgs.nixlore.dev>
References: <191899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191899#issuecomment-1265700266
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that version 0.26.3 was released but it's not easy to package because it accidentally broke compatibility with the macOS SDK version used in Nixpkgs.
Let's merge this version first because of the vulnerability and then worry about the newer update later.
