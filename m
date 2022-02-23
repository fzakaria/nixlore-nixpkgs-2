From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-ssh: init at 1.0
Date: Wed, 23 Feb 2022 12:28:23 +0000
Message-ID: <161443.c1048732764@nixpkgs.nixlore.dev>
In-Reply-To: <161443@nixpkgs.nixlore.dev>
References: <161443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161443#issuecomment-1048732764
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the script allows users to specify their own command to open the ssh session (https://gitlab.com/Programie/krunner-ssh/-/tree/master#terminal-command). Would it be possible to implement this functionality perhaps by either patching the default in runner.py or specifying it in the service file?
