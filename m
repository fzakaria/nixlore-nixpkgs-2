From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract4: apply patches to fix build on aarch64-darwin
Date: Fri, 12 Nov 2021 19:44:21 +0000
Message-ID: <145654.c967414770@nixpkgs.nixlore.dev>
In-Reply-To: <145654@nixpkgs.nixlore.dev>
References: <145654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145654#issuecomment-967414770
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it wasn't tagged but it does exist https://github.com/tesseract-ocr/tesseract/blob/4.1/ChangeLog

I don't think that date is a release date, so maybe 4.1.2 actually hasn't been released yet?
EDIT: Seems like https://github.com/tesseract-ocr/tesseract/commit/c1a56cceb90eb4dcce7a58a169599d1932fc8745 is what the 4.1.2 tag should point to, but the changelog was modified afterwards.
