From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn: Remove not compliant options
Date: Sun, 23 Oct 2022 08:46:55 +0000
Message-ID: <189703.c1288054326@nixpkgs.nixlore.dev>
In-Reply-To: <189703@nixpkgs.nixlore.dev>
References: <189703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189703#issuecomment-1288054326
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. The annoying thing is, that NixOS test uses nspawn definitions and therefor we could not see this issue comming. I will prepare today a fix with a test.
