From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: matrix-synapse 1.92.3 (security)
Date: Sat, 23 Sep 2023 09:59:30 +0000
Message-ID: <256862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256862
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This week we released Synapse 1.92.3 in response to CVE-2023-4863,
> a critical vulnerability in libwebp.
> Server administrators are encouraged to upgrade as soon as possible.

I'm not sure whether our libwebp used by Pillow is patched in another way.

---

- Package name: matrix-synapse
- Latest released version: 1.92.3
- Current version on the unstable channel: 1.92.1
- Current version on the stable/release channel: 1.92.1

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)


**Notify maintainers**

@ma27
@fadenb
@mguentner
@ralith
@dandellion
@sumnerevans
@nickcao

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256862
