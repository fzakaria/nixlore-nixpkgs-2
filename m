From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose-language-service: init at 0.1.3
Date: Fri, 21 Apr 2023 08:45:07 +0000
Message-ID: <225844.c1517488813@nixpkgs.nixlore.dev>
In-Reply-To: <225844@nixpkgs.nixlore.dev>
References: <225844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225844#issuecomment-1517488813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was about to add this one too. Although wouldn't it be better to define this in `node-packages.nix`?

nodePackages is an unmaintainable pile of code and we should not add to much more onto it.
