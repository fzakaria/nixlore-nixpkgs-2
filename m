From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: also wrap scripts, pretty error, show hints
Date: Thu, 14 Jul 2022 11:11:58 +0000
Message-ID: <181465.c1184316776@nixpkgs.nixlore.dev>
In-Reply-To: <181465@nixpkgs.nixlore.dev>
References: <181465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181465#issuecomment-1184316776
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapQtAppsHook` only needs `nativeBuildInputs = [ qtbase ]`
