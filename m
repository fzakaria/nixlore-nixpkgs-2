From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qalculate-qt pulls in a lot of run-time dependencies
Date: Mon, 26 Jun 2023 15:44:12 +0000
Message-ID: <239487.c1607747234@nixpkgs.nixlore.dev>
In-Reply-To: <239487@nixpkgs.nixlore.dev>
References: <239487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239487#issuecomment-1607747234
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that helps, maybe https://github.com/NixOS/nixpkgs/pull/239781 is no longer necessary?

For this issue, yes

But not sure if there is a package need qttools (qt plugin `libqquickwidget.so`) as runtime dependency
