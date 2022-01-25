From: "chikei" <chikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: JetBrains `remote-dev-server`
Date: Tue, 25 Jan 2022 10:22:47 +0000
Message-ID: <153335.c1021031991@nixpkgs.nixlore.dev>
In-Reply-To: <153335@nixpkgs.nixlore.dev>
References: <153335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153335#issuecomment-1021031991
X-GitHub-Login: chikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, if you like me make `/lib64/ld-linux-x86-64.so.2` available through `system.activactionScripts` (I need this for some dependencies of some language anyway), let JetBrains Gateway download a standalone intellij just works.
