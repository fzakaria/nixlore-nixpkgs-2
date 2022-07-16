From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: abseil-cpp LTS is out of date
Date: Sat, 16 Jul 2022 02:24:33 +0000
Message-ID: <181672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181672
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [X] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: abseil-cpp

current version: 20210324.2, 20211102.0
desired version: [20220623.0](https://github.com/abseil/abseil-cpp/releases/tag/20220623.0)

I was going to create a PR to update Abseil, but then I found that there are two versions of the package, so I don't know what I am supposed to do.

The version 20211102.0 was added by @jonringer in a0da54e4d11c289b0c8b5fae54bd77be0cb5af10.

Also, it looks that an update to abseil-cpp needs to target staging?

###### Notify maintainers

maintainers:

@andersk

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181672
