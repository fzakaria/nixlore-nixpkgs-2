From: "tehnick" <tehnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] eiskaltdcpp: remove build dependency from boost
Date: Sat, 20 Mar 2021 00:45:51 +0000
Message-ID: <116998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116998
X-GitHub-Login: tehnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ Remove eiskaltdcpp-cli-xmlrpc: it is absolutely useless because XML-RPC
  support in eiskaltdcpp-daemon is currently in a broken state
+ Update cmake options

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116998
base-commit: 27746002e1119c5871424bffec11fdbcb0644c4c
