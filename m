From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noise-repellent: 0.2.1 -> 0.2.3
Date: Sun, 07 Aug 2022 08:24:26 +0000
Message-ID: <183576.c1207357038@nixpkgs.nixlore.dev>
In-Reply-To: <183576@nixpkgs.nixlore.dev>
References: <183576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183576#issuecomment-1207357038
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw cmake can probably be removed from nativeBuildInputs:
https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/meson-cmake.md
