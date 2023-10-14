From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reco: init at 4.0.1
Date: Sat, 14 Oct 2023 10:30:41 +0000
Message-ID: <261004.r1678000736@nixpkgs.nixlore.dev>
In-Reply-To: <261004@nixpkgs.nixlore.dev>
References: <261004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261004#pullrequestreview-1678000736
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just tried this change. The binary came out to be `com.github.ryonakano.reco`, which is unexpected. Ideally it should be just `reco` instead. Also, when I try to record, it says failed to create the GStreamer pulsesrc element "sys_sound". Do you have the same issue?
