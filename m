From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unityhub on unstable(3.4.2) can't open Unity Editor 2019.4.39f1
Date: Tue, 13 Jun 2023 20:59:28 +0000
Message-ID: <236381.c1590017189@nixpkgs.nixlore.dev>
In-Reply-To: <236381@nixpkgs.nixlore.dev>
References: <236381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236381#issuecomment-1590017189
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were the steps I did:
1. Open the hub and the project, note the `libssl` error.
2. Quit the hub.
3. Edit my system config with the change and rebuild
4. Open the hub and the project, no error.
Didn't need to reinstall the editor, this was on editor `2021.3.16f1`
