From: "nealfennimore" <nealfennimore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 17 Apr 2024 14:31:20 +0000
Message-ID: <230623.c2061404213@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2061404213
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work @V3ntus! I wonder why that process is exiting. Can you try running the binary manually to see what's happening?

Just FYI for the config stuff there's [env variables](https://documentation.wazuh.com/current/user-manual/agent/deployment-variables/deployment-variables-linux.html) that can be used to configure the agent
