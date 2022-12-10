From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv_img_conv: init at 0.4.0
Date: Sat, 10 Dec 2022 14:55:20 +0000
Message-ID: <204924.c1345281327@nixpkgs.nixlore.dev>
In-Reply-To: <204924@nixpkgs.nixlore.dev>
References: <204924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204924#issuecomment-1345281327
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt I have modified the PR to include your suggestions. The package is written in a really weird way, which required me to execute it using ts-node. According to https://github.com/lvgl/lv_img_conv#example-usage , you should be able to somehow execute the compiled version as well, but it never worked for me. In any case, feel free to review, I welcome any critique.
