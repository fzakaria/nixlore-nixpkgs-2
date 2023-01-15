From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdt: separate buildInputs and add wayland package
Date: Sun, 15 Jan 2023 01:24:37 +0000
Message-ID: <210795.c1383014695@nixpkgs.nixlore.dev>
In-Reply-To: <210795@nixpkgs.nixlore.dev>
References: <210795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210795#issuecomment-1383014695
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may set `strictDeps = true;` in addition, to make sure all inputs are set correctly.
