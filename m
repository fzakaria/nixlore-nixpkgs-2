From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lapce segfaults when opening a file or folder
Date: Mon, 19 Sep 2022 15:25:28 +0000
Message-ID: <191563.c1251177401@nixpkgs.nixlore.dev>
In-Reply-To: <191563@nixpkgs.nixlore.dev>
References: <191563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191563#issuecomment-1251177401
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a package called `gsettings-desktop-schemas`, maybe we need to add it to buildInputs to make this works?
