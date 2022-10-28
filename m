From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhs: init at 0.1.1
Date: Fri, 28 Oct 2022 15:20:35 +0000
Message-ID: <198112.c1295128638@nixpkgs.nixlore.dev>
In-Reply-To: <198112@nixpkgs.nixlore.dev>
References: <198112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198112#issuecomment-1295128638
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vendor/golang.org/x/sys/unix/syscall.go:83:16: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)

It just seems so weird -- why would it be set to 1.16...?
