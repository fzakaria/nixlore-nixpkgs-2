From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Convert remaining python2 applications over to python3
Date: Mon, 02 Nov 2020 12:29:00 +0000
Message-ID: <101964.c720442314@nixpkgs.nixlore.dev>
In-Reply-To: <101964@nixpkgs.nixlore.dev>
References: <101964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101964#issuecomment-720442314
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We stopped using datadog-agent and started hosting our own prometheus monitoring.
The datadog-agent build process is quite painful, so it might be a bit of work to update to the latest version.
