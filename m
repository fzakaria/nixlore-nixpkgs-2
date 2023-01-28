From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice Base crashes at start
Date: Sat, 28 Jan 2023 18:23:48 +0000
Message-ID: <212659.c1407457460@nixpkgs.nixlore.dev>
In-Reply-To: <212659@nixpkgs.nixlore.dev>
References: <212659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212659#issuecomment-1407457460
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying libreoffice-fresh on some older releases:

release-22.05@0874168639713f produces the same result.
release-21.11@eabc38219184 does not crash. It presents a dialog with an error:

> JRE is Defective
> LibreOffice requires a Java Runtime Environment (JRE) to perform this task. The selected JRE is defective. Please select another version or install a new JRE and select it under Tools - Options - LibreOffice - Advanced.
