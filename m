Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470800;
	b=34aXuvtm24JImx+poMdi9cQqK2jgjN689nMnY7LInW7dEUpYe5Zj8pNnRNpvnpMwGMsT
	 klxVFd/58c2DQZKdZ1S7FgMsz/MUkKjKL/yL7fTFYRILr8zyHK7I0xRvMQuS9RsnHpD+w
	 DNArUKBAYjsystfAr62oo/c1/Ik26PCLCmbE/0UVcOIQsxEp6uYOofjP4bza4e48lCPco
	 U/6Bu+q/eQFR7fyz42X3eVvJ6umpz3RJ6KIP3kr7F4G8qwfeVAGZiSTHZU81QRcEHxei4
	 H8c4vCIuKAp9VzsWiZEAlvLL5d8Ad2lg/RXF6L4Y7LQx2WG7Tz6QpjrCCrN+wj1cnOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470800;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=eQJfQWI1K3DeZ43HUlP27bjOok4i4fOud4NwO85TeKo=;
	b=o3I+RTvyYJFILVfzve98g1euvb5D86DH2UBxNBJsAPGJ3Y2qTJN2RFF+DJRT4U/h5qjK
	 0l4+mEUdh9Zu2KJv8iFs8z97jq5mWFDEBU+cbMJj9IXL1sEJYWPPhzCFX9AJudZoBtyH/
	 iEHT7B661f0kq3W8aDToCqCMVt2BookXivpZdobl9iwbhkQ1a8Nab3RG8eOndulYCUoEl
	 sKjFzmS2dUkTmkgbGO0eaIYI8mXp1bJ0D/LuM5RwoNNV5N0AwYr6koskpOCjet3NP85bD
	 pJtuBcQuhKwW2XTWNznDlE2ABtr3VIo/nZ58XNTrVSl4pBa3ZNqQ9e75lr/skRH8E6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg3Hq1Am;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E07C606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 01:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg3Hq1Am
Received: by smtp.kernel.org (Postfix) with ESMTPS id 36B9B1F01564
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 01:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797470800;
	bh=eQJfQWI1K3DeZ43HUlP27bjOok4i4fOud4NwO85TeKo=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=bg3Hq1AmznWR8PE80h+tFzja8ai9zfQILCqmdEiUjF5ETF0jtfVS4blFV4h5tPD+s
	 PuqyYk3xI+Opad4NTDp15wboiUR982cWRhpjZW+hRPesLXLM5UsG2w04bJgUNkEWkr
	 jfXjp6R9wo5MFlfdA0fbNHMTyHgt3g3wGVso9CocxhtuuI5emTwpMnhhoM+An0y1J+
	 sZrdQNdc7prnH6Dcc1jxhxg5eWs1zREgEcPhGsqSHvZXPqcqCG4KAxVeyJt9QRQYhS
	 cRl0hKozCqfqzMUvkW3i2+mHQpCc/KAeBgmzfwyJb7WlVaPV9Uqnvn5pofi/iQaoKc
	 yOYWzE01CGIfw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 29532240040D; Thu, 17 Dec 2026 01:26:40 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 220748] usb: xhci_queue_isoc_tx_prepare ignore start_frame and
 always assumes URB_ISO_ASAP is set
Date: Thu, 17 Dec 2026 01:26:39 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: ghmiles328@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-220748-208809-r8PNP8xBVo@https.bugzilla.kernel.org/>
In-Reply-To: <bug-220748-208809@https.bugzilla.kernel.org/>
References: <bug-220748-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D220748

Graham Miles (ghmiles328@gmail.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |ghmiles328@gmail.com

--- Comment #29 from Graham Miles (ghmiles328@gmail.com) ---
Data point from a MOTU 24Ao (07fd:0005, bcdDevice 2.00) running around the
clock as a multi-room player: Linux 7.3 PREEMPT_RT, PipeWire 1.6, xHCI, 24
channels at 48 kHz.

Building on comments #20 and #26 we carry an out-of-tree snd-usb-audio patch
set:

1. After any stop, toggle the alternate setting of both streaming interfaces
(OUT and IN), not only OUT.
2. Treat a missed interval on either data endpoint as a gap (-EXDEV, an
unexpected new start frame, a late capture URB, or more than 24 ms without a
URB) and stop both PCMs with an XRUN, so both interfaces are reset together=
 and
restarted OUT first.
3. Start both streams on the first complete packet of the implicit-feedback=
 IN
stream; a partly filled first URB left a fixed offset in 4 of 300 starts.

Why (2) is needed: before it, a 20 ms stall of the xHCI IRQ thread shifted
capture by 8 channels while both PCMs kept running, so a reset at stop time
never ran.

Result: a 21-day soak with 0 channel shifts, checked every 25 ms by a pilot
tone looped from outputs 23-24 to inputs 13-14. Test audio played on all zo=
nes,
45 minutes on and 15 off (4,569 player starts on top of a USB stream that k=
ept
running), and one afternoon added about 1,600 deliberately forced USB stream
recoveries while testing a PipeWire fix.

Question for Dylan: comment #20 says more recent MOTU devices "won't fall o=
ut
of sync due to missed intervals". Is a firmware update planned, or possible,
that gives the AVB-line devices (24Ao, 1248, 8A, 16A, ...) the same behavio=
ur,
resynchronising the channel order by itself after a missed interval? Host-s=
ide
recovery works, but every reset is an audible restart, and it cannot catch a
gap the host never sees. We would gladly test a beta firmware.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
