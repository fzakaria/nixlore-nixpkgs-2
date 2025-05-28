From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages_8_{5,6}: drop
Date: Wed, 28 May 2025 08:58:02 +0000
Message-ID: <222692.c2915525246@nixpkgs.nixlore.dev>
In-Reply-To: <222692@nixpkgs.nixlore.dev>
References: <222692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222692#issuecomment-2915525246
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mind removing these two versions of Coq if it helps clean up some no longer used versions of OCaml. Users that absolutely need very old Coq versions can always go back in time using the right nixpkgs commit anyway (e.g., with https://lazamar.co.uk/nix-versions/?channel=nixpkgs-unstable&package=coq_8_6).
