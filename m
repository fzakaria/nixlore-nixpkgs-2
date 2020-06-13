From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kristall: init at 0.2
Date: Sat, 13 Jun 2020 14:12:46 +0000
Message-ID: <90226.r430141806@nixpkgs.nixlore.dev>
In-Reply-To: <90226@nixpkgs.nixlore.dev>
References: <90226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90226#pullrequestreview-430141806
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Apart from the fact that you should use the qt `mkDerivation` instead of `stdenv.mkDerivation` with `wrapQtAppsHook`, this is looking good to me.
