From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_syslogng_3.38.1_=E2=86=92_4.1.1?=
Date: Tue, 21 Mar 2023 00:27:56 +0000
Message-ID: <222265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222265
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update it, but it seems like it wants to build a virtualenv and fetch dependencies.
Not sure how to to properly fix it. Maybe just customizing the python and adding the deps will be enough.

- Package name: syslogng
- Latest released version: 4.1.1

- Current version on the unstable channel: 3.38.1
- Current version on the stable/release channel: 3.38.1

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@ryantm @tobim
-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222265
