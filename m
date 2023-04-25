From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 1.13.0 -> 1.14.0
Date: Tue, 25 Apr 2023 06:43:22 +0000
Message-ID: <228011.c1521234753@nixpkgs.nixlore.dev>
In-Reply-To: <228011@nixpkgs.nixlore.dev>
References: <228011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228011#issuecomment-1521234753
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @gador ! Copy and paste oversights… It's fixed now and `nix build .#python3Packages.djangorestframework-guardian2.src --rebuild` works as intended.
