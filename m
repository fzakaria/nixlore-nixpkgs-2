From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins-job-builder: Fix link to documentation, use mkEnableOption
Date: Thu, 29 Jun 2023 17:06:17 +0000
Message-ID: <226684.r1505751596@nixpkgs.nixlore.dev>
In-Reply-To: <226684@nixpkgs.nixlore.dev>
References: <226684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226684#pullrequestreview-1505751596
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you migrate this option away from `mkOption` to `mkEnableOption`, while you are at it? :)
