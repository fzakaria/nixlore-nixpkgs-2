From: "quetz" <quetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build
Date: Fri, 15 Jan 2021 21:06:48 +0000
Message-ID: <109420.c761197646@nixpkgs.nixlore.dev>
In-Reply-To: <109420@nixpkgs.nixlore.dev>
References: <109420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109420#issuecomment-761197646
X-GitHub-Login: quetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin here. And looks like moby is set only for linux at https://github.com/NixOS/nixpkgs/blob/8e4690c0ca9c729673339b69b8e070a9df707741/pkgs/applications/virtualization/docker/default.nix#L63
