From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcery: init at 1.15.0
Date: Tue, 16 Apr 2024 19:44:06 +0000
Message-ID: <244908.c2059807803@nixpkgs.nixlore.dev>
In-Reply-To: <244908@nixpkgs.nixlore.dev>
References: <244908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244908#issuecomment-2059807803
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if `downloadPage` should be set to what I set it to currently, because you'd probably download it using `pip` or from the `vscode` extension store.

- `downloadPage` for the vscode-extension would be a link to the extension at vscode marketplace.
- `downloadPage` for the python package would be a link to the package at pypi.
Homepage is usually where the source code is kept. (GitHub, GitLab, etc)
