From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of custom home option in transmission result failed to set up mount namespacing error
Date: Fri, 28 Oct 2022 04:36:27 +0000
Message-ID: <183429.c1294443898@nixpkgs.nixlore.dev>
In-Reply-To: <183429@nixpkgs.nixlore.dev>
References: <183429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183429#issuecomment-1294443898
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sudnam: I didn't expect so simple workaround. I tried with different chmod but creating directories(.config, .incoming and Download) solved problems. Thank you.
