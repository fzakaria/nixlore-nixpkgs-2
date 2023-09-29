From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ytui-music is not working on my end
Date: Fri, 29 Sep 2023 14:07:38 +0000
Message-ID: <258033.c1740954472@nixpkgs.nixlore.dev>
In-Reply-To: <258033@nixpkgs.nixlore.dev>
References: <258033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258033#issuecomment-1740954472
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait issue seems to be solved with respect to adding `libmpv-rs`.

The current package is behind one tag/release.
Should probably update the package to `main` and call it `2.0.0` ?
