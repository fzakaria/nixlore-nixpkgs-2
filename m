From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensmtpd: support cross compile
Date: Tue, 26 Apr 2022 13:28:02 +0000
Message-ID: <170379.c1109798069@nixpkgs.nixlore.dev>
In-Reply-To: <170379@nixpkgs.nixlore.dev>
References: <170379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170379#issuecomment-1109798069
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops I had forgotten to land the suggestion comment, need to retrigger CI (and remember to squash&merge and not just merge)

@ofborg build opensmtpd pkgsCross.aarch64-multiplatform.opensmtpd
