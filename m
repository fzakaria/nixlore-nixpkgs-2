From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310 is broken on x86_64-darwin
Date: Tue, 18 Jan 2022 07:31:41 +0000
Message-ID: <154120.c1015139713@nixpkgs.nixlore.dev>
In-Reply-To: <154120@nixpkgs.nixlore.dev>
References: <154120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154120#issuecomment-1015139713
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://docs.python.org/release/3.10.1/whatsnew/changelog.html#python-3-10-1-final
I get a feeling that the https://bugs.python.org/issue34602 is the culpit
Will attempt bisecting python still
