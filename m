From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeModulesClosure: fixup firmware extraction
Date: Sun, 23 Aug 2020 21:27:16 +0000
Message-ID: <96008.c678827130@nixpkgs.nixlore.dev>
In-Reply-To: <96008@nixpkgs.nixlore.dev>
References: <96008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96008#issuecomment-678827130
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the following patch works for me: [0001-modinfo-dont-print-module-name-when-field-is-given.txt](https://github.com/NixOS/nixpkgs/files/5115091/0001-modinfo-dont-print-module-name-when-field-is-given.txt)
Is linux-modules@vger.kernel.org the right place to post this?

(edit: updated patch)
