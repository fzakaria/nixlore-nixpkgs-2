From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] libreoffice: updates + updateScript + reformat
Date: Sat, 30 Sep 2023 13:02:52 +0000
Message-ID: <257853.c1741761936@nixpkgs.nixlore.dev>
In-Reply-To: <257853@nixpkgs.nixlore.dev>
References: <257853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257853#issuecomment-1741761936
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build libreoffice-still
@ofborg build libreoffice-fresh
@ofborg build libreoffice-qt

Hopefully when ofborg gets separate commands, it will create a separate job for each variant.
