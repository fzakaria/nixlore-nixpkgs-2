From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: mark dotnet unbroken on Darwin
Date: Sat, 04 Jun 2022 11:40:59 +0000
Message-ID: <176000.c1146593279@nixpkgs.nixlore.dev>
In-Reply-To: <176000@nixpkgs.nixlore.dev>
References: <176000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176000#issuecomment-1146593279
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into that approach briefly, but I couldn’t find that table already packaged and available in nixpkgs. However, I didn’t try downloading or building it. I try that. I assume it should be a separate PR since sandboxing isn’t the default for Darwin, and it could involve other changes.
