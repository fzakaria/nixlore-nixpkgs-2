From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs not working with settings sync provided by vscode
Date: Tue, 11 Apr 2023 18:50:47 +0000
Message-ID: <225079.c1503921275@nixpkgs.nixlore.dev>
In-Reply-To: <225079@nixpkgs.nixlore.dev>
References: <225079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225079#issuecomment-1503921275
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK! This is *NOT* a bug.

The issue was that I was using `code-insiders` on my other machines and regular `code` on my NixOS install. Settings Sync keeps the setting separate. 

I will post on the Discourse thread too.

Closing.
