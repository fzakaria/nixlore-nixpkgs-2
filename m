From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.vadimcn.vscode-lldb: Error `failed to get reply to handshake packet` on `x86_64-darwin`
Date: Tue, 13 Dec 2022 08:59:48 +0000
Message-ID: <148946.c1347963595@nixpkgs.nixlore.dev>
In-Reply-To: <148946@nixpkgs.nixlore.dev>
References: <148946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148946#issuecomment-1347963595
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like the build itself is broken. I wonder if it will help if we can bring the build closer two what we get via `vadimcn.vscode-lldb` installation using vscode module install, which works flawlessly... I am not knowledgable enough to fix the nix scripts though. 

@nigelgbanks, have you actually had a time to look into this problem?
