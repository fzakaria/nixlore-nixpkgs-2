From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gama: refactor
Date: Sun, 15 Oct 2023 09:17:58 +0000
Message-ID: <260146.rc1359839820@nixpkgs.nixlore.dev>
In-Reply-To: <260146.rc1359838104@nixpkgs.nixlore.dev>
References: <260146@nixpkgs.nixlore.dev> <260146.rc1359838104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260146#discussion_r1359839820
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gama/result.yaml b/pkgs/by-name/ga/gama/result.yaml

Confusingly, `gama-local` outputs `xml` when you input `yaml`, I'll change the name of the result file to make that more obvious.
