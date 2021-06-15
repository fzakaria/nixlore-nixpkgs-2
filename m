From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oraclejdk8: 8u271 -> 8u281
Date: Tue, 15 Jun 2021 11:37:29 +0000
Message-ID: <110798.c861424223@nixpkgs.nixlore.dev>
In-Reply-To: <110798@nixpkgs.nixlore.dev>
References: <110798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110798#issuecomment-861424223
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Processing is patched. The patch has been submitted upstream, they haven't opined on it yet.

For the record, upstream won't merge. We already differed from them in that we kept JDK8 up-to-date whereas they didn't.

>Processing 3.5.4 uses the JDK 8u202 because of licensing changes by Oracle after that release that prevent us from distributing the software.

https://github.com/processing/processing/pull/6156#issuecomment-861092401
