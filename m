From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: Import a patch to fix an issue with Pidgin
Date: Tue, 03 Nov 2020 07:10:06 +0000
Message-ID: <102534.c720945034@nixpkgs.nixlore.dev>
In-Reply-To: <102534@nixpkgs.nixlore.dev>
References: <102534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102534#issuecomment-720945034
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has already been fixed by bumping pango to 1.47.0, see https://github.com/NixOS/nixpkgs/issues/101458.
The commit hasn't made into master yet, though. Since pango has meny reverse depencencies it had to go though staging.
