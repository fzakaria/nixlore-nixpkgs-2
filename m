From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blktrace: adding patch for CVE-2018-10689 from upstream.
Date: Tue, 01 Dec 2020 16:15:32 +0000
Message-ID: <104454.c736655444@nixpkgs.nixlore.dev>
In-Reply-To: <104454@nixpkgs.nixlore.dev>
References: <104454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104454#issuecomment-736655444
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `fetchpatch` to acquire the patch, we don't need to track it in nixpkgs. Also the commit message needs the usual improvements.
