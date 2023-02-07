From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Tue, 07 Feb 2023 08:08:36 +0000
Message-ID: <213983.c1420356678@nixpkgs.nixlore.dev>
In-Reply-To: <213983@nixpkgs.nixlore.dev>
References: <213983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213983#issuecomment-1420356678
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nesnera you're on a non-enUS locale. Just a hunch but it could be that. Try running it with enUS-utf8.
