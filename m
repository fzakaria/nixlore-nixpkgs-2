From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: fix dataDir placement, add log & logFile options
Date: Tue, 08 Mar 2022 10:35:06 +0000
Message-ID: <147063.c1061634697@nixpkgs.nixlore.dev>
In-Reply-To: <147063@nixpkgs.nixlore.dev>
References: <147063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147063#issuecomment-1061634697
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a use-case for changing the log destination? I think probably everyone will want to log to systemd on NixOS.
