From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: allow adding an extension
Date: Tue, 06 Apr 2021 14:23:16 +0000
Message-ID: <118662.c814162593@nixpkgs.nixlore.dev>
In-Reply-To: <118662@nixpkgs.nixlore.dev>
References: <118662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118662#issuecomment-814162593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A better approach may be to use file to detect the type of the file.

I think it is better to add the filetype we expect to prevent file detection issues and attacks.
