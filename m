From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.11] libcamera: 0.0.1 -> 0.0.3
Date: Tue, 17 Jan 2023 23:53:25 +0000
Message-ID: <207987.c1386253624@nixpkgs.nixlore.dev>
In-Reply-To: <207987@nixpkgs.nixlore.dev>
References: <207987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207987#issuecomment-1386253624
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in 681024d4bf4dbe626cc1b5bd3e795d1247ebdd8c. If we really need libcamera 0.0.3 on NixOS 22.11 there needs to be a good reason for it and pipewire to be backported.
