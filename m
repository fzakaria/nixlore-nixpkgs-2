From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: skip performance sensitive tests
Date: Wed, 15 Dec 2021 19:44:19 +0000
Message-ID: <150770.c995159048@nixpkgs.nixlore.dev>
In-Reply-To: <150770@nixpkgs.nixlore.dev>
References: <150770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150770#issuecomment-995159048
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, yeah, that doesn't work :(, I just realized that I changed how PHP builds, but not how its extensions build. Oops.
