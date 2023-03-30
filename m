From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: build qtdoc and some clear up
Date: Thu, 30 Mar 2023 13:12:06 +0000
Message-ID: <223271.r1365082045@nixpkgs.nixlore.dev>
In-Reply-To: <223271@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271#pullrequestreview-1365082045
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And although we are already doing these finding qttools in `PATH` things in qt5, bear in mind that this is not the canonical way, as outlined in https://github.com/NixOS/nixpkgs/pull/214943 (Basically the same thing, but for qmake)
