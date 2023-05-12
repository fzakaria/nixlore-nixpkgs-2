From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-dephell: update Cargo.lock and switch to openssl 3
Date: Fri, 12 May 2023 19:36:01 +0000
Message-ID: <231514.c1546196558@nixpkgs.nixlore.dev>
In-Reply-To: <231514@nixpkgs.nixlore.dev>
References: <231514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231514#issuecomment-1546196558
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the upstream support darwin? If not we could set `meta.platforms`.
