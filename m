From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugtrain: init at v0.4.1
Date: Mon, 12 Oct 2020 21:39:52 +0000
Message-ID: <100333.c707359808@nixpkgs.nixlore.dev>
In-Reply-To: <100333@nixpkgs.nixlore.dev>
References: <100333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100333#issuecomment-707359808
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkg-config` belongs in `nativeBuildInputs`.

I get some build errors when removing `pkg-config` from `buildInputs`.
