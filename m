Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650324;
	b=dk6ZSAZ+4P4sCWxsf9K4S2zx86rsIqsaPxC5VbV+1BR4tm92RCYKi35Mz/RtX0imvaD1
	 18KfHB7ZQzWlvoHdrB9NMae7gM2iNwN56+fUMCQGAp1vor9XmPzh1moyBU9mU6mVGyAW5
	 IED/YMDusBX0bep2xUnAS2rN6BxvnVX6thJlHVkjKwLRPkyGj3dj58YDTDduwjl3mC230
	 rSNlmRydCGxpn4VAaQ4yxRzsj/sZE0sE2peurhMbOeD6nO0gY5cplGSB5WUNWkfyjWM2k
	 Hjmi2Nk3GVS2j4jvDkQrV7lLo82mMbXuRIwFJJ4Hj16wuk1cIOpc9Tny+SidJeO4vPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650324;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=Yf35lks+yHkKjtIc09f1ZaM1loieht62gAKGihuu0YA=;
	b=JxiTMLcnYwTG5psdTwE5nHHCnvcPBFOkjANHa0+rGEWGcQcVPsd7qlvk05OoC9gXlNI/
	 N2K8J7FK/24ykiubNrJh+0CEQ/MyiIPCA7N3a7sSF0W0CjA9h867SiziculsYl8xUZ5Sp
	 lFcfZ9LoDLE+0JjQYE4cQWxOS2ym8B4JTLE/RURbTDMeLciMCTxFnQe33cgElXYX7TZNx
	 xcz//URqPRwyfruBF1GXTItUrJzkN9iNhQGZw1TQxaXAwglNRk19PAOG40PU/BUTH06yE
	 R8GAEYI+9M1SWry6CpSKMWQoeMILJlGlq5C9VMLUMlvlRqkmwC/ZS3y+ksQILq8oYeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4FH8pPp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF6D606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 13:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4FH8pPp
Received: by smtp.kernel.org (Postfix) with ESMTPS id 0B8451F00A07
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 13:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650324;
	bh=Yf35lks+yHkKjtIc09f1ZaM1loieht62gAKGihuu0YA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=d4FH8pPpjMzuvwqwAldZQxU7HePhVqfaWkkfdh4v0vi/SNErxxhqGpK44k73aTzsC
	 uXaIXSMufkxgx/kOyEZNddBwZZYNKaoeVeNNIHs9IBCQjkU4S4vBeZex08BuKObOZA
	 ZArAlAidj+LahBK2b06xC2lwFMOLVmHBpBP07ueLHyGKsd2DUnJ20yeHtLB9b4gaPK
	 yWNyPDSzXlAcLx3dBGTQ7OOI/TdJO4GokferkaYVG5aWu5bP8Mxr6TPprwFI66/hom
	 Vk2Btxh/RgIKBUo3aHa1Y3gywvdBu04KG3vv0yKwm7SszuXA8g0MA7gm5zXv9mQMFT
	 yxS2+12PcLoSA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 07D31240040C; Mon,  7 Dec 2026 13:32:04 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222360] igc doing double free_irq on resume causing USB to
 fail.
Date: Mon, 07 Dec 2026 13:32:03 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: pakar@imperialnet.org
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222360-208809-ZI4kghVElx@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222360-208809@https.bugzilla.kernel.org/>
References: <bug-222360-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222360

--- Comment #1 from Patric (pakar@imperialnet.org) ---

Update:

I have updated to latest stable 7.3.8 and tested suspend/resume a couple of
times and the issue with loosing USB *seems* to have disappeared. (3
suspend/resume so far)

Displays connected via the dock (Displaylink tunnel over TB4) have started
acting strange now instead where one monitor turns on but second monitor do=
es
not but system reports the display as active. To get the second display wor=
king
again i disable and enable that specific monitor. DisplayPort MST is used f=
or
both monitors connected to the dock.

Feels like it's similar issues i saw ~1-1.5 years ago where the TB4 connect=
ion
was not correctly handled during resume and drivers using devices on the TB4
connection (both displays and pci-e tunnels) experienced issues.

Did get a second calltrace now so submitting that too. This trace with both
call-traces is after a clean boot and a single test-suspend/resume cycle.

Attaching dmesg-2026-12-07.txt for the full dmesg with both call trace's.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
