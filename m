From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.debugpy build error under aarch64-darwin
Date: Wed, 17 Aug 2022 23:46:34 +0000
Message-ID: <185289.c1218679276@nixpkgs.nixlore.dev>
In-Reply-To: <185289@nixpkgs.nixlore.dev>
References: <185289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185289#issuecomment-1218679276
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt this will make a difference, but debugpy was recently updated to 1.6.3. It looks like hydra still hasn't gotten around to building it yet: https://hydra.nixos.org/eval/1776603?filter=debugpy&compare=1776531&full=
