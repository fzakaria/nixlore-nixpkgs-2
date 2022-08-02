From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_19: init at 1.19
Date: Tue, 02 Aug 2022 21:57:46 +0000
Message-ID: <181797.c1203253791@nixpkgs.nixlore.dev>
In-Reply-To: <181797@nixpkgs.nixlore.dev>
References: <181797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181797#issuecomment-1203253791
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should take this opportunity to convert the file into a generic one. Copying it with every new go release just duplicates code.

This has been discussed before and the `go` maintainers were fine with the status quo. Even if we do decide to switch to a generic style derivation it doesn't need to happen now.
