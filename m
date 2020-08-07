From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jupyterhub, jupyter-telemetry: 1.0.0 -> 1.1.0, init at 0.1.0
Date: Fri, 07 Aug 2020 18:32:17 +0000
Message-ID: <94866.c670652116@nixpkgs.nixlore.dev>
In-Reply-To: <94866@nixpkgs.nixlore.dev>
References: <94866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94866#issuecomment-670652116
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chiroptical you didn't have to close, you could have done:
```
git rebase --onto=origin/master HEAD^^
git push .. .. --force
```
then in github, go to "edit" and change target branch to master
