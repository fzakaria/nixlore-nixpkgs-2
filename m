From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode missing libGLESv2.so, gpu accel disabled
Date: Fri, 11 Aug 2023 18:49:19 +0000
Message-ID: <248200.c1675221314@nixpkgs.nixlore.dev>
In-Reply-To: <248200@nixpkgs.nixlore.dev>
References: <248200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248200#issuecomment-1675221314
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to bring bundled `/lib/vscode/libGLESv2.so` back so that it works for everybody? Would bringing it back break https://github.com/NixOS/nixpkgs/pull/245705?
