From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: do not depend on utillinuxMinimal
Date: Tue, 04 Aug 2020 18:54:38 +0000
Message-ID: <91712.c668767127@nixpkgs.nixlore.dev>
In-Reply-To: <91712@nixpkgs.nixlore.dev>
References: <91712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91712#issuecomment-668767127
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Why did you close the PR?

Why doesn't the build need utillinux? The code had/has a conditional on linux >= 4.15 (and we support e.g. 4.19).
