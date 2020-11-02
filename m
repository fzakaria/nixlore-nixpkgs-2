From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Mon, 02 Nov 2020 23:11:06 +0000
Message-ID: <99968.c720777585@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-720777585
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since I have buildFHSUserEnv sourcing your bash terminal. It should be inheriting from your normal shell
