From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gohufont package collision with spleen
Date: Tue, 07 Jul 2020 07:29:35 +0000
Message-ID: <92534.c654655874@nixpkgs.nixlore.dev>
In-Reply-To: <92534@nixpkgs.nixlore.dev>
References: <92534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92534#issuecomment-654655874
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works by chance: terminus fonts.dir file is inside `share/fonts/terminus/`, while it's common to put it under `share/fonts/misc`.
