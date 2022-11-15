From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: 2.9.0.beta11 -> 2.9.0.beta12
Date: Tue, 15 Nov 2022 22:41:08 +0000
Message-ID: <201236.r1181645610@nixpkgs.nixlore.dev>
In-Reply-To: <201236@nixpkgs.nixlore.dev>
References: <201236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201236#pullrequestreview-1181645610
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That was quick, thanks! 

Updated my test system from 2.9.0.beta11 on unstable and NixOS Discourse staging on 22.05 (with the additional commit 499b26b7b8464238af0b0893c1319ed94425a7f0 for yarnOfflineCache). 

Tested basic posting functionality, backups, outgoing mail, creating topics via mail and the following plugins: discourse-assign, discourse-canned-replies, discourse-checklist, discourse-docs, discourse-solved, discourse-spoiler-alert, discourse-voting.

Reviewed-by: dpausp <dpausp@users.noreply.github.com>
