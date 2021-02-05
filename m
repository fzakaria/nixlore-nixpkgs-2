From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: Add fishEnvPreInit option
Date: Fri, 05 Feb 2021 01:01:42 +0000
Message-ID: <111978.c773707575@nixpkgs.nixlore.dev>
In-Reply-To: <111978@nixpkgs.nixlore.dev>
References: <111978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111978#issuecomment-773707575
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was somewhat tempted to try and autodetect the `bash` flag based on the extension, thus allowing this to be specified as a string, but I thought that might be unnecessarily complicated.
