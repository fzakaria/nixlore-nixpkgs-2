From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: add fixed patch for CVE-2022-37434
Date: Mon, 08 Aug 2022 21:29:40 +0000
Message-ID: <185693.c1208631859@nixpkgs.nixlore.dev>
In-Reply-To: <185693@nixpkgs.nixlore.dev>
References: <185693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185693#issuecomment-1208631859
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

built `curl.tests` on x86_64-linux, even the nginx test (which failed to build yesterday with the broken zlib patch)
