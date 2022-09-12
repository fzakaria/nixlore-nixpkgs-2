From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: allow older openssl codecs
Date: Mon, 12 Sep 2022 18:24:19 +0000
Message-ID: <190950.c1244128980@nixpkgs.nixlore.dev>
In-Reply-To: <190950@nixpkgs.nixlore.dev>
References: <190950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190950#issuecomment-1244128980
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should go to staging-next since this option _requires_ openssl 3.x, and would break the build on master.

edit: Aaaaah my keyboard is malfunctioning, sorry about that
