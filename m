From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.13.0 -> 4.14.0
Date: Fri, 16 Jun 2023 22:26:11 +0000
Message-ID: <238153.c1595386581@nixpkgs.nixlore.dev>
In-Reply-To: <238153@nixpkgs.nixlore.dev>
References: <238153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238153#issuecomment-1595386581
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a slight issue with Github Copilot extension:

`[ERROR] [default] [2023-06-16T22:23:02.345Z] GitHub Copilot could not connect to server. Extension activation failed: "Unknown method $activateByEvent on actor ExtHostSearch"`

We need to check if the issue is still there after updating the extension.
