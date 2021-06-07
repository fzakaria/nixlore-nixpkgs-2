From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leptonica: 1.80.0 -> 1.81.0
Date: Mon, 07 Jun 2021 23:43:48 +0000
Message-ID: <126119.r677970706@nixpkgs.nixlore.dev>
In-Reply-To: <126119@nixpkgs.nixlore.dev>
References: <126119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126119#pullrequestreview-677970706
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` happy on macos 10.15, nixos x86_64 (though the `gscan2pdf` tests appear to be a little flaky and only passed the second time, initially failing: `t/1601_import_DjVu.t .......................... Dubious, test returned 255 (wstat 65280, 0xff00)`)

Reviewed-by: risicle <risicle@users.noreply.github.com>
