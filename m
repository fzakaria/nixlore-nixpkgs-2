From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-07
Date: Fri, 08 Sep 2023 21:57:31 +0000
Message-ID: <253854.c1712268843@nixpkgs.nixlore.dev>
In-Reply-To: <253854@nixpkgs.nixlore.dev>
References: <253854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253854#issuecomment-1712268843
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverting 9f52275e52509dc667e6b42514ce1531416254a5 does allow the build to continue and isn't an stdenv rebuild. :S

https://github.com/NixOS/nixpkgs/pull/250889#issuecomment-1703906193
