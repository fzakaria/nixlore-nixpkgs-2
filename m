From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa_23: init at 23.0.1
Date: Sun, 26 Feb 2023 16:40:18 +0000
Message-ID: <217883.c1445404950@nixpkgs.nixlore.dev>
In-Reply-To: <217883@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883#issuecomment-1445404950
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, _if_ we're going to do this, we should describe some way how to use it, right?  (I think it will have more value later, on stable NixOS)

I know there are options `hardware.opengl.package` (and `.package32`) but they're marked as internal and I'm not sure if switching this way really works without issues.
