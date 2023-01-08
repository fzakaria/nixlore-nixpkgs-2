From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wkhtmltopdf is using deprecated qtwebkit
Date: Sun, 08 Jan 2023 13:10:01 +0000
Message-ID: <209680.c1374832821@nixpkgs.nixlore.dev>
In-Reply-To: <209680@nixpkgs.nixlore.dev>
References: <209680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209680#issuecomment-1374832821
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expected behaviour doesn't seem to be possible (wkhtmltopdf/wkhtmltopdf#3391), and since the project is abandoned upstream, I have no doubt that the project will be removed from nixpkgs in the future.

Closing in favour of #53079.
