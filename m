From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] thunderbirdPackages.thunderbird-115: init at 115.0
Date: Thu, 13 Jul 2023 09:22:28 +0000
Message-ID: <243227.c1633880853@nixpkgs.nixlore.dev>
In-Reply-To: <243227@nixpkgs.nixlore.dev>
References: <243227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243227#issuecomment-1633880853
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps wait with switching the `thunderbird-bin` default on 23.05?  The older one will remain supported upstream for more than a month, and we haven't had that much testing so far.
