Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278134;
	b=U1h8zyNmKThE5sygdLUkgfPLWEORPPMZeX1oJ83vcwKKQNdPHpCukDXa0sLQFiEukp9D
	 y1DmIxg1LUDHp7cOWOpFAM0mgiaZW1NtmVkZ5M6p5p9Xi2dGEj+yds/BZ0CVbtniKqls8
	 HiGw2zOTXj/E/wHeF+PdO8BfC4iqq4Oe5DYSIB/E3kbeZoh7Ojolgk0k3rZ9eJkbAUvZv
	 ayf9iHmfr+GV+Lfh1rHnJiZfaL5REUVLRnZrmLBFra8AYVRNngn2NpKvhoxnRUWD9FY6c
	 PyfNeiapgOS7dFXaPy+1BT+j7MWtuTu3gp69YM6NUERLeOKR56jLAYKu5nmNAics7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278134;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=Ot6dN3/oRXE0q8BrVqMM3bLfcc5ZXcO8+CUGRNy4UOc=;
	b=GW/4tNcjOYfQWCBufchbFLjCiQMbhEJySeD7QBdYGue4L1OJ+ubM64WlNGQru+hbkIPW
	 gM3HBMTJ9lrIWk2E6+RaTWO2YBEr59YVJGlT/tIWjXz3OXPf3X+tAM5xzRgR/+Rhc0RDz
	 G7z9sG29FjiZzM+MC+bxpCjlaeyoWW5A3ET3x21OrQ2ZhGjtHYvvWij03tXF91bSGGbh6
	 +PqN+fiBuCNeGtoviiMaBIy9e4n3HowGOi9oZA8/JQUNqTFpZBQBTRvy4NADQG+v6iGyD
	 tuX/gi3zO7fY5Ho/PbuPmpl9rOnh1WHoJ2CBTU7NXMEliHgytO/4AJNC8FP0VLd9ikg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmSWtJmL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795B3606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 06:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmSWtJmL
Received: by smtp.kernel.org (Postfix) with ESMTPS id 0E9661F00898
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 06:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796278134;
	bh=Ot6dN3/oRXE0q8BrVqMM3bLfcc5ZXcO8+CUGRNy4UOc=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=TmSWtJmL2RFEWPiQvS+rg4E/F4scauA1pZm7YrMDsWFj21UOozQQzK6y5X4Yn9t8P
	 0ZmeJsZN3uTnskp3qGMDrNht3Va6a/SpvNHa1o+pJkbtq1Vq6oSiTfInwmn7xuRWBv
	 irdYT8PxBJbpXw410rxgNsg/d6qXzKeA3QrI/gjVMnsCjX8wqyA/t/aQiqIRDoArdT
	 /+ys9l64Xa5H6gclXZBh2sO9bof2BJu9LSjdaX4m3Xix0t3T3bHktt+ByYZGmvitMs
	 tld1GP0gD2tS0YyqzvYNkVqZmeXp6tqPvbBIPYWBgqHHNv21qs+NI/8TjNUnHVFtCV
	 3e1baAQwyDhlg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 01AC4240040E; Thu,  3 Dec 2026 06:08:54 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222298] hid-steelseries-arctis kernel module not working for
 SteelSeries Arctis 7 1038:12ad
Date: Thu, 03 Dec 2026 06:08:53 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: billtran1632001@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-222298-208809-eoLcjGbaHr@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222298-208809@https.bugzilla.kernel.org/>
References: <bug-222298-208809@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222298

Tr=E1=BA=A7n Nam Tu=E1=BA=A5n (billtran1632001@gmail.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |billtran1632001@gmail.com

--- Comment #4 from Tr=E1=BA=A7n Nam Tu=E1=BA=A5n (billtran1632001@gmail.co=
m) ---
(In reply to im from comment #3)
> It looks like this is specific to the Arctis 7, and is due to commit
> 7e749a7.  A message on the LKML has a potential fix -- I am running 7.3.6
> with this patch and can confirm it fixes all issues I was seeing on the
> Arctis 7.  Essentially, the driver is sending the connection message and =
the
> battery status message without a delay between them, and the receiver can=
't
> cope.  Combined with another bug that tries to report battery status even
> when the headset isn't on, the new driver simply doesn't work for this ex=
act
> model.=20=20
>=20=20=20
>=20
> The aforementioned patch by Martin Oberleiter is found in the following L=
KML
> post: https://lkml.iu.edu/2610.3/13307.html

That seems to have fix the issue on my end.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
