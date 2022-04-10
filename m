From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Sun, 10 Apr 2022 14:51:49 +0000
Message-ID: <162538.c1094290703@nixpkgs.nixlore.dev>
In-Reply-To: <162538@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#issuecomment-1094290703
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello! after upgrading `python3Packages.ipympl` to v0.8.8 with this merge build of this package fails because it lacks `matplotlib` as buildinput. i already opened a pr (#168148) to this.
