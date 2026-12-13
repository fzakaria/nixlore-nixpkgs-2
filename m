From: "ekisu" <ekisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: 4501 -> 4594
Date: Sun, 13 Dec 2026 22:56:39 +0000
Message-ID: <601758.r6322745734@nixpkgs.nixlore.dev>
In-Reply-To: <601758@nixpkgs.nixlore.dev>
References: <601758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601758#pullrequestreview-6322745734
X-GitHub-Login: ekisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the cached build of Vita3K 4594 on x86_64-linux with Vulkan (AMD Radeon RX 6750 XT). Danganronpa: Trigger Happy Havoc booted, responded to input, and reached the main menu at 60 FPS. The game and emulator both closed normally through the UI.

https://github.com/user-attachments/assets/d2f71126-4493-4c38-b45f-f1b9373ba504

Reviewed-by: ekisu <ekisu@users.noreply.github.com>
