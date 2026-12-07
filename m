From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Mon, 07 Dec 2026 19:14:20 +0000
Message-ID: <181484.c7493306491@nixpkgs.nixlore.dev>
In-Reply-To: <181484@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#issuecomment-7493306491
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this needs?

```
environment.HOME = "/var/lib/mlflow"
```

```
serve-artifacts = true
```
