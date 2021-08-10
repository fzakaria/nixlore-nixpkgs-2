From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: 1.28.6 -> 1.28.8
Date: Tue, 10 Aug 2021 13:30:57 +0000
Message-ID: <132805.c896031090@nixpkgs.nixlore.dev>
In-Reply-To: <132805@nixpkgs.nixlore.dev>
References: <132805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132805#issuecomment-896031090
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backport failure is good, I forgot we only updated to modemmanager 1.16 after 21.05, no need to do it manually.
