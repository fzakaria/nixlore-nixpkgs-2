From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: gnome-shell-3.36.5: 1 advisory [4.3]
Date: Sun, 31 Jan 2021 12:13:51 +0000
Message-ID: <99773.c770372869@nixpkgs.nixlore.dev>
In-Reply-To: <99773@nixpkgs.nixlore.dev>
References: <99773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99773#issuecomment-770372869
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fix has actually been in since 3.31.90. This apparently [keeps popping up](https://github.com/NixOS/nixpkgs/search?q=CVE-2019-3820+is%3Aissue&type=issues) due to data in NIST not being synced properly: https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/851#note_688043
