From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvfancontrol: init at 0.5.1
Date: Mon, 31 May 2021 12:21:12 +0000
Message-ID: <125070.c851453589@nixpkgs.nixlore.dev>
In-Reply-To: <125070@nixpkgs.nixlore.dev>
References: <125070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125070#issuecomment-851453589
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, it seems that it only works if the X session is attached to the card. [The creator did link a way to possibly make this work through faking a display.](https://github.com/foucault/nvfancontrol/issues/11)
