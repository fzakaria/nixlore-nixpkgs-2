From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: webkitgtk_5_0
Date: Wed, 16 Feb 2022 01:42:21 +0000
Message-ID: <160219.c1041005013@nixpkgs.nixlore.dev>
In-Reply-To: <160219@nixpkgs.nixlore.dev>
References: <160219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160219#issuecomment-1041005013
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if you link webkitgtk against GTK 4, you get 5.0 ABI version. So far I have not packaged it because it is not considered stable yet and no project depends on it AFAIK, so I could not be bothered to endure the painfully slow build.
