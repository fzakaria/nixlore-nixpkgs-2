From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.20 -> 1.21
Date: Fri, 30 Apr 2021 20:51:22 +0000
Message-ID: <121318.c830381072@nixpkgs.nixlore.dev>
In-Reply-To: <121318@nixpkgs.nixlore.dev>
References: <121318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121318#issuecomment-830381072
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that at least `sway` still builds (depends on important packages) and tested cross-compilation (which should've been broken before?). Anyway, should be fine (I don't think `wayland-protocols` ever caused any issues).
