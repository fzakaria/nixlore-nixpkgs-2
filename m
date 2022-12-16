From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-cts: init at 1.3.4.1
Date: Fri, 16 Dec 2022 10:45:21 +0000
Message-ID: <202854.r1220632736@nixpkgs.nixlore.dev>
In-Reply-To: <202854@nixpkgs.nixlore.dev>
References: <202854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202854#pullrequestreview-1220632736
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
╭─pedrohlc at desktop in /home/pedrohlc/.cache/nixpkgs-review/pr-202854
╰─λ ./results/vulkan-cts/bin/deqp-vk -n dEQP-VK.api.smoke.triangle
Writing test log into TestResults.qpa
dEQP Core unknown (0xcafebabe) starting..
  target implementation = 'Default'

Test case 'dEQP-VK.api.smoke.triangle'..
  Pass (Rendering succeeded)

DONE!

Test run totals:
  Passed:        1/1 (100.0%)
  Failed:        0/1 (0.0%)
  Not supported: 0/1 (0.0%)
  Warnings:      0/1 (0.0%)
  Waived:        0/1 (0.0%
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
