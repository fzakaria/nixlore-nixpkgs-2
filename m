From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 applications: Plugin uses incompatible Qt library
Date: Tue, 20 Jun 2023 13:37:04 +0000
Message-ID: <227795.c1598808438@nixpkgs.nixlore.dev>
In-Reply-To: <227795@nixpkgs.nixlore.dev>
References: <227795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227795#issuecomment-1598808438
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no it didn't work, but the actual crash is because gsettings schemas are not installed because qgnomeplatform probably only works on gnome properly.
