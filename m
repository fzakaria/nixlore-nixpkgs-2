From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osslsigncode: 2.3 -> 2.5
Date: Mon, 13 Mar 2023 18:13:21 +0000
Message-ID: <221030.c1466666336@nixpkgs.nixlore.dev>
In-Reply-To: <221030@nixpkgs.nixlore.dev>
References: <221030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221030#issuecomment-1466666336
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please open a pull request with the fix in the osslsigncode repo and use link to the patch instead of adding patch file to the nixpkgs tree.

Unfortunately, a diff against master and a diff against the 2.5 release aren't quite compatible, so this wouldn't apply; mtrojnar/osslsigncode@1c678bf926b78c947b14c46c3ce88e06268c738e has touched the relevant lines in the interim.
