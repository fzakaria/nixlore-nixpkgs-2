From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manix: 0.6.3 -> 0.7.1
Date: Thu, 12 Oct 2023 23:48:35 +0000
Message-ID: <260061.c1760545179@nixpkgs.nixlore.dev>
In-Reply-To: <260061@nixpkgs.nixlore.dev>
References: <260061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260061#issuecomment-1760545179
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you. I'll close this issue and restart

@lecoqjacob no need to close this PR.

You can reset your last 2 commits with

```console
git reset --soft HEAD~2
```

and then stage and commit the chunks individually, followed by

```console
git push --force-with-lease
```

 :smile:
