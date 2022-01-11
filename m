From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: split2flac: broken (but not developed anymore, remove?)
Date: Tue, 11 Jan 2022 13:29:07 +0000
Message-ID: <154555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154555
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`split2flac` fails to compile on `nixos-unstable` because of a broken Python 2 dependency (`pytest-forked`).

### Additional context
According to the github home page, `split2flac` is not anymore developed and replaced by `unflac`, see https://git.sr.ht/~ft/unflac,

### Notify maintainers
@jfrankenau

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154555
