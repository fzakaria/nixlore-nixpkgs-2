From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neard: fix build
Date: Sun, 05 Dec 2021 02:06:39 +0000
Message-ID: <147756.c986152331@nixpkgs.nixlore.dev>
In-Reply-To: <147756@nixpkgs.nixlore.dev>
References: <147756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147756#issuecomment-986152331
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build but unfortunately breaks at runtime. https://github.com/NixOS/nixpkgs/pull/148193 is the proper fix.
