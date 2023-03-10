From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.3.5 -> 22.3.6
Date: Fri, 10 Mar 2023 10:45:46 +0000
Message-ID: <217832.c1463616808@nixpkgs.nixlore.dev>
In-Reply-To: <217832@nixpkgs.nixlore.dev>
References: <217832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217832#issuecomment-1463616808
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any plans for backporting Mesa 22.3 to NixOS 22.11? I am affected by [this regression](https://gitlab.freedesktop.org/mesa/mesa/-/issues/7755) which seems to have only been fixed in 22.3 but not in 22.2. Also Mesa 22.2 is EOL for a few months now.

> This is the lasted planned release of the 22.2.x series, and you should plan to migrate to 22.3.x soon.

https://lists.freedesktop.org/archives/mesa-announce/2022-December/000696.html
