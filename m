From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu_top: init at 0.1.7
Date: Tue, 02 May 2023 20:22:34 +0000
Message-ID: <229378.c1532099219@nixpkgs.nixlore.dev>
In-Reply-To: <229378@nixpkgs.nixlore.dev>
References: <229378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229378#issuecomment-1532099219
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably needs the usual touches for Wayland/libX11.

I'm also getting the crash/backtrace though, and opened: https://github.com/Umio-Yasuno/amdgpu_top/issues/11
