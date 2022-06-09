From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.vadimcn.vscode-lldb fails to build
Date: Thu, 09 Jun 2022 15:53:50 +0000
Message-ID: <176697.c1151314163@nixpkgs.nixlore.dev>
In-Reply-To: <176697@nixpkgs.nixlore.dev>
References: <176697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176697#issuecomment-1151314163
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting shows the build has been fixed again by #177002

So the build failure has probably the same cause as #176127
