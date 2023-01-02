From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: fix build
Date: Mon, 02 Jan 2023 14:46:02 +0000
Message-ID: <208723.r1233831978@nixpkgs.nixlore.dev>
In-Reply-To: <208723@nixpkgs.nixlore.dev>
References: <208723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208723#pullrequestreview-1233831978
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[Fixup](https://github.com/erikarvstedt/nixpkgs/commits/paperless-ngx-add-poppler-ea).
The idea is to put all dependency defs to the top.
Also note the commit msg fix: `reoder` -> `reorder`.

Fetch with:
```bash
git fetch https://github.com/erikarvstedt/nixpkgs paperless-ngx-add-poppler-ea
git show FETCH_HEAD
```
