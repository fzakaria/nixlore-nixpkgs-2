From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] nomad_0_11: mark as insecure
Date: Wed, 24 Feb 2021 22:06:49 +0000
Message-ID: <114177.c785416479@nixpkgs.nixlore.dev>
In-Reply-To: <114177@nixpkgs.nixlore.dev>
References: <114177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114177#issuecomment-785416479
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then let's backport b64df08a5fa2b12be9275c4cf963b1bd83446af9 too, so that `nomad` defaults to a supported version for 20.09 :)
