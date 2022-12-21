From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferdium: add support of wayland
Date: Wed, 21 Dec 2022 10:25:50 +0000
Message-ID: <207076.c1361131592@nixpkgs.nixlore.dev>
In-Reply-To: <207076@nixpkgs.nixlore.dev>
References: <207076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207076#issuecomment-1361131592
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is better to use the commandLineArgs to add the pipewire capturer. User may not want to use if they need to select windows instead of sharing the entire screen.
