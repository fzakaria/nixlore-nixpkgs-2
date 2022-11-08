From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt514.qt5.qtwebengine: fix build
Date: Tue, 08 Nov 2022 11:13:04 +0000
Message-ID: <200027.c1307039118@nixpkgs.nixlore.dev>
In-Reply-To: <200027@nixpkgs.nixlore.dev>
References: <200027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200027#issuecomment-1307039118
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`substitute(): ERROR` aren't fatal, they're more like a warning, only in the log.
