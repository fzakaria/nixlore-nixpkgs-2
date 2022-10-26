From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bees not building
Date: Wed, 26 Oct 2022 19:20:26 +0000
Message-ID: <197463.c1292519736@nixpkgs.nixlore.dev>
In-Reply-To: <197463@nixpkgs.nixlore.dev>
References: <197463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197463#issuecomment-1292519736
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to a breaking change in Linux (https://github.com/torvalds/linux/commit/94dfc73e7cf4a31da66b8843f0b9283ddd6b8381) and needs an upstream fix in Bees.
