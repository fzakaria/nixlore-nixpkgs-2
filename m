From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.janeStreet: 0.14 -> 0.15
Date: Thu, 21 Apr 2022 04:27:30 +0000
Message-ID: <166033.c1104695149@nixpkgs.nixlore.dev>
In-Reply-To: <166033@nixpkgs.nixlore.dev>
References: <166033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166033#issuecomment-1104695149
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can also confirm packages build, as evidenced by e.g. [this GH Actions run](https://github.com/anmonteiro/nix-overlays/runs/6106220718?check_suite_focus=true).

The only error I ran into was the (already known and reported) https://github.com/janestreet/core_unix/issues/2.
