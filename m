From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Mon, 29 Mar 2021 22:43:21 +0000
Message-ID: <115368.c809761067@nixpkgs.nixlore.dev>
In-Reply-To: <115368@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#issuecomment-809761067
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Thanks for the details!

This gives me the needed input to suggest a change to Kirigami so that they either start using `kicontheme` or do the equivalent lookup. Otherwise I fear their apps will look *real weird* being all broken on non-plasma setups!
