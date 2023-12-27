From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Wed, 27 Dec 2023 18:12:26 +0000
Message-ID: <237978.c1870525030@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1870525030
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While there hasn't been much activity in https://github.com/electron/electron/issues/39449, there was at least one important data point I missed (https://github.com/electron/electron/issues/39449#issuecomment-1741330933) suggesting Electron 27 *might* fix some of the crashes.

Some comments on the VSCode issue (starting around https://github.com/microsoft/vscode/issues/184124#issuecomment-1853602649) seem to concur, but since I don't have a guaranteed reproduction method, I can't really test it myself.
