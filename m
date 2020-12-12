From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent doesn't see python
Date: Sat, 12 Dec 2020 11:51:14 +0000
Message-ID: <104221.c743744742@nixpkgs.nixlore.dev>
In-Reply-To: <104221@nixpkgs.nixlore.dev>
References: <104221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104221#issuecomment-743744742
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #59293 was closed probably because `:` was missing and the contributor noted that the extension was not working, but couldn't or not cared to figure out why.

Merge of https://github.com/NixOS/nixpkgs/pull/106735 solves the question.
