From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: kill private dbus instance on exit
Date: Thu, 22 Apr 2021 15:57:49 +0000
Message-ID: <120222.c824968156@nixpkgs.nixlore.dev>
In-Reply-To: <120222@nixpkgs.nixlore.dev>
References: <120222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120222#issuecomment-824968156
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the EditorConfig check seems to be complaining about trailing whitespace that was already there and just close to the change? should we remove that to make the check happy, or just leave it?
