From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: 455.38 -> 455.45.01
Date: Thu, 19 Nov 2020 14:48:30 +0000
Message-ID: <104244.r534520530@nixpkgs.nixlore.dev>
In-Reply-To: <104244@nixpkgs.nixlore.dev>
References: <104244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104244#pullrequestreview-534520530
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes for reference:

> Fixed a bug in a Vulkan blending optimization that could produce incorrect results. Some of the Vulkan titles affected by this bug were:
Life is Strange 2
Shadow of the Tomb Raider
Fixed an issue that caused Vulkan swapchain creation to fail for full-screen windows when a G-SYNC monitor is connected.

Reviewed-by: baracoder <baracoder@users.noreply.github.com>
