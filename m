From: "Xpirix" <Xpirix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Mon, 19 Jan 2026 18:20:19 +0000
Message-ID: <157862.c3769625745@nixpkgs.nixlore.dev>
In-Reply-To: <157862@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#issuecomment-3769625745
X-GitHub-Login: Xpirix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much @willcohen . I have tested it on an M1 Pro, and it seems to be working nicely. Here are some random, simple tests that I ran:

- [x] Install a plugin from the repo
- [x] Open a project
- [x] Make some edits
- [x] Open attribute table
- [x] Render a Map

Cc @imincik

https://github.com/user-attachments/assets/224e2966-eafe-4611-9226-55c06620e4f0
