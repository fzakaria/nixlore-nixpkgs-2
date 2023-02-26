From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Control Center dies on clicking "View and Customize Shortcuts"
Date: Sun, 26 Feb 2023 11:29:32 +0000
Message-ID: <188404.c1445336614@nixpkgs.nixlore.dev>
In-Reply-To: <188404@nixpkgs.nixlore.dev>
References: <188404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188404#issuecomment-1445336614
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will only happen when you have shortcut extensions such as GPaste installed (and not added to `sessionPath`).
