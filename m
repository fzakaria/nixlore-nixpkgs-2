From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxe-pe: 9.4.0 -> 10.1.0
Date: Sun, 15 May 2022 15:59:38 +0000
Message-ID: <171445.c1126969604@nixpkgs.nixlore.dev>
In-Reply-To: <171445@nixpkgs.nixlore.dev>
References: <171445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171445#issuecomment-1126969604
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xxe-pe.override { acceptLicense = true; }` builds and launches.

Change log says Java 17 platforms are also supported, maybe we can switch to that.

https://www.xmlmind.com/xmleditor/_download/xxe-perso-9_4_0.zip is 404 for me, maybe we need to upload the source to web.archive.org in the future.

/cc @jtojnar
