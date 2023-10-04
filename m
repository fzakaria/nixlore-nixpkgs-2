From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation version from VERSION file appends a dash (-) to derivation path
Date: Wed, 04 Oct 2023 12:12:38 +0000
Message-ID: <258969.c1746751854@nixpkgs.nixlore.dev>
In-Reply-To: <258969@nixpkgs.nixlore.dev>
References: <258969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258969#issuecomment-1746751854
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that the VERSION file contains a newline that gets replaced with a dash during sanitization?
