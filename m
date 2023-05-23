From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pymanopt: incompatibility with scipy >=1.10
Date: Tue, 23 May 2023 15:03:28 +0000
Message-ID: <233629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233629
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of now, pymanopt (both 2.1.1 and master) is incompatible with newer scipy. Tests produce the following output: [pymanopt_test_failure.log](https://github.com/NixOS/nixpkgs/files/11545587/pymanopt_test_failure.log).

Relevant PRs: #233607, #233626

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233629
