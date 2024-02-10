From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantum-driver: init at 1.1.84
Date: Sat, 10 Feb 2024 09:19:50 +0000
Message-ID: <158132.c1936949971@nixpkgs.nixlore.dev>
In-Reply-To: <158132@nixpkgs.nixlore.dev>
References: <158132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158132#issuecomment-1936949971
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrew-isakov should be `fetchzip` instead of `fetchurl`. Try using this PR https://github.com/NixOS/nixpkgs/pull/287705
