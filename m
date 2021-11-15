From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrByPath function
Date: Mon, 15 Nov 2021 13:57:22 +0000
Message-ID: <145952.r806089932@nixpkgs.nixlore.dev>
In-Reply-To: <145952@nixpkgs.nixlore.dev>
References: <145952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145952#pullrequestreview-806089932
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Please rename it to something not `map`, like `updateByAttrPath`; see comment for motivation.
 - Please add tests in `lib/tests`.
