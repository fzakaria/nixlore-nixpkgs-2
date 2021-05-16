From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: 0.1.2-pre -> archived, fix build (x86_64-linux)
Date: Sun, 16 May 2021 02:49:00 +0000
Message-ID: <123106.c841757391@nixpkgs.nixlore.dev>
In-Reply-To: <123106@nixpkgs.nixlore.dev>
References: <123106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123106#issuecomment-841757391
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer The original question was whether we should remove `xcbuild` because it may become abandonware, and IMO the general answer should be "it depends". And, in this case we can't remove `xcbuild` unless we find something to replace, as many things depend on this to build.
