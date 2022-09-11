From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] paperless: use `imagemagickBig`
Date: Sun, 11 Sep 2022 19:58:40 +0000
Message-ID: <190836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190836
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
`imagemagickBig` has `gs` support. This fixes a warning during thumbnail generation (`convert: no images defined`).
The type of thumbnails that are generated is unchanged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/190836
base-commit: 44ef157f555e57f529326a6e96a8b9aaedd3413a
