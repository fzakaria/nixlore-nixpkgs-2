From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby_2_7 will go EOL 2023-03-31, change default to ruby_3_0 or ruby_3_1
Date: Mon, 16 Jan 2023 19:19:09 +0000
Message-ID: <211134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211134
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
So we'll have an EOL `ruby` for a few months on 22.11, which isn't ideal, but we really shouldn't go into 23.05 like that.

Also, `ruby_2_7` does not support `openssl_3`, which is why I noticed this when looking into stuff for #210452

### Notify maintainers
@vrthra @manveru @marsam

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211134
