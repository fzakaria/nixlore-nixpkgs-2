From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auth0-cli: init at 0.11.10
Date: Sat, 03 Sep 2022 13:31:23 +0000
Message-ID: <189335.c1236121190@nixpkgs.nixlore.dev>
In-Reply-To: <189335@nixpkgs.nixlore.dev>
References: <189335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189335#issuecomment-1236121190
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi if the upstream enable CGO, then we want that to ripple through here so we have to guess less. I don't see a benefit in mirroring their config.
