From: "senges" <senges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubecolor `0.0.20` has a `0.0.21` fork
Date: Tue, 15 Nov 2022 15:15:09 +0000
Message-ID: <201330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201330
X-GitHub-Login: senges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: kubecolor

current version: 0.0.20
desired version: 0.0.21

###### Notify maintainers

maintainers: @ivankovnatsky @SuperSandro2000
new repo maintainer : @prune998

###### Note for maintainers

Original [hidetatz/kubecolor](https://github.com/hidetatz/kubecolor) repo remains unmaintained and current version (`0.0.20`) faces few behavior problems, for example alias completion is half-broken on Zsh.
A fork [kubecolor/kubecolor](https://github.com/kubecolor/kubecolor) is working on these issues, that seems to be fixed for me in the new release `0.0.21`.

Maybe switching to the main kubecolor fork could be considered a good mid-long term solution ?

Thanks alot :pray:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201330
