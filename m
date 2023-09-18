From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine: Fix missing X11 libraries for Wayland build
Date: Mon, 18 Sep 2023 07:48:26 +0000
Message-ID: <255835.c1722904933@nixpkgs.nixlore.dev>
In-Reply-To: <255835@nixpkgs.nixlore.dev>
References: <255835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255835#issuecomment-1722904933
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also unsure why `isLinux` checked, line 130 has shows X11 also working on darwin, But I'm not sure on how X11 works on there to comment further.
