From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.wee-slack: 2.6.0 -> 2.7.0
Date: Thu, 25 Feb 2021 11:10:33 +0000
Message-ID: <114258.c785816769@nixpkgs.nixlore.dev>
In-Reply-To: <114258@nixpkgs.nixlore.dev>
References: <114258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114258#issuecomment-785816769
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Change to the new Conversations API. The old API will stop working on 2021-02-24, which means that older versions of wee-slack will not work after this (fixes #792).

Requires a port to stable, because wee-slack on 20.09 stopped working yesterday.
