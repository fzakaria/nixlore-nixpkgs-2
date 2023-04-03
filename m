From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: default to 23.0.1
Date: Mon, 03 Apr 2023 04:54:02 +0000
Message-ID: <223238.c1493657908@nixpkgs.nixlore.dev>
In-Reply-To: <223238@nixpkgs.nixlore.dev>
References: <223238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223238#issuecomment-1493657908
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see nothing preventing this:

> Rebuilding the world with an overlay that sets `mesa = final.mesa_23;` *does* result in a working desktop
