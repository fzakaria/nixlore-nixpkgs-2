From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eludris: init at 0.3.3
Date: Thu, 16 Mar 2023 14:25:06 +0000
Message-ID: <220556.r1343893753@nixpkgs.nixlore.dev>
In-Reply-To: <220556@nixpkgs.nixlore.dev>
References: <220556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220556#pullrequestreview-1343893753
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, there appears to be a merge conflict. Other than that, it seems satisfactory to me. You may want to consider utilizing `hash` and `cargoHash` in lieu of `sha256` and `cargoSha256`.
