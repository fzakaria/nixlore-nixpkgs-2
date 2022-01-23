From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Sun, 23 Jan 2022 19:28:44 +0000
Message-ID: <151902.c1019551432@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1019551432
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'm waiting for this to land.  Electron works under XWayland, and there are other override mechanisms, so the only argument in favor of keeping sway_1_6 is to enable users to choose a third workaround mechanism as opposed to one of two others.  Given the added maintenance cost, I can't find the value.
