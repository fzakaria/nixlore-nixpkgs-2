From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd stage 1 networking: Use KeepConfiguration
Date: Sun, 11 Jun 2023 17:30:16 +0000
Message-ID: <237154.c1586256577@nixpkgs.nixlore.dev>
In-Reply-To: <237154@nixpkgs.nixlore.dev>
References: <237154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237154#issuecomment-1586256577
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, actually this should use `mkDefault`, so I'll fix that when I get back to my desktop (EDIT: done)
