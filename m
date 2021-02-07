From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcms2: 2.11 -> 2.12
Date: Sun, 07 Feb 2021 15:13:39 +0000
Message-ID: <112304.c774690660@nixpkgs.nixlore.dev>
In-Reply-To: <112304@nixpkgs.nixlore.dev>
References: <112304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112304#issuecomment-774690660
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look okay: https://littlecms.com/blog/2021/02/06/lcms2-2.12/

A build system for fast float plug-in has been added but we do not use that yet (IIRC, app has to explicitly enable it).
