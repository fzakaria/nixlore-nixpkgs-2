From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgx: init at 0.4.5
Date: Wed, 10 Aug 2022 09:08:36 +0000
Message-ID: <185767.c1210385291@nixpkgs.nixlore.dev>
In-Reply-To: <185767@nixpkgs.nixlore.dev>
References: <185767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185767#issuecomment-1210385291
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, also noticed `libiconv` is also only needed on Darwin and `LIBCLANG_PATH` was unnecessary.
