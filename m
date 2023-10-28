From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Sat, 28 Oct 2023 02:56:13 +0000
Message-ID: <255185.c1783675687@nixpkgs.nixlore.dev>
In-Reply-To: <255185@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#issuecomment-1783675687
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liarokapisv I added symlinks for all executables, and also added the missing runtime files for a few specific applications.

I added code to generate and install the desktop entries for the GUI applications you listed, but it does not seem to work yet. Do you have an idea why the icons won't show?
