From: "timkwist-afresh" <timkwist-afresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: tfupdate
Date: Mon, 08 May 2023 20:35:35 +0000
Message-ID: <230765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230765
X-GitHub-Login: timkwist-afresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Update version constraints in your Terraform configurations

**Metadata**

* homepage URL: https://github.com/minamijoyo/tfupdate
* source URL: https://github.com/minamijoyo/tfupdate
* license: mit
* platforms: darwin_arm64, linux_arm64, windows_arm64

--------

Release page: https://github.com/minamijoyo/tfupdate/releases

Copied install info from readme: 

### macOS

If you are a macOS user, you can install `tfupdate` via either [Homebrew](https://brew.sh) or [MacPorts](https://www.macports.org):

#### Homebrew

```bash
$ brew install minamijoyo/tfupdate/tfupdate
```

#### MacPorts

```bash
$ sudo port install tfupdate
```

### Download

Download the latest compiled binaries and put it anywhere in your executable path.

https://github.com/minamijoyo/tfupdate/releases

### Source

If you have Go 1.19+ development environment:

```
$ go install github.com/minamijoyo/tfupdate@latest
$ tfupdate --version
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230765
