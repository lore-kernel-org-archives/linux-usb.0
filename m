Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151773;
	b=jRGIZ86JnBZ6pL9GbvKIgZ7yMyVEATTw8UW8NYwm9vTsJ3du91ykQejn/1NZfVHgeex8
	 ipTJ0/xRzrywCPL0nhOzs4Y48GA463QcUJtxYsmT76JEGIoC2h3kxVDVLhWopHIPL+8Iu
	 YJWNcluxQhcJhuYwdS7409qiK+J9ObjzHwxihUOZ3iX+CJMk1dgv0TLTDDa39tlHduv14
	 aGM/v5eQb4ClQ2VuIPoxu4r/1VTOprr9uQK3gtqoGHv2kHYtDFkWYcJXCnmSSkEP4YrBz
	 RN66iE/f/cbn6e0O/MYc41VKcwf02ppejdHq2vM4CNn0n5jW26kObkg8RX5B8RSxnJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151773;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=IU9xT2F8d6o9cuuY5dSlkfRx7NACP9tL05A9XzfErLg=;
	b=kYI0i03fNUd01ZEc5oqQfsbPs9AfmckWJ7DVU6i7fAMB0testUjLCRAWQRLODugoaMV+
	 zZAwxzn0KOljdkepBI0IjUU6Z0NkEoCrHq+ZPOOAT9+JT+S+TjHPRPtbyFgz1enamOqhc
	 P23vHtcC/QlMXsQVjUW5p4VBUYK6L75r6kLxsgBJUcdqjJyqQ2a43vqtW/vESJCiJcKBy
	 QGSqeh4fhgwhIAnExuq8m7/V3yb001e4ok1YZU/vwvCTsdSP62jLqzXJKVrhmDCSrO8m7
	 HippdyhYl8vFZv37f8QXCYzdpoTOWiniM30078iWVZ0H63zAyzhmLWIfkUXymmfJxwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayUvoJug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB81606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 19:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayUvoJug
Received: by smtp.kernel.org (Postfix) with ESMTPS id C8BB41F00893
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 19:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151772;
	bh=IU9xT2F8d6o9cuuY5dSlkfRx7NACP9tL05A9XzfErLg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ayUvoJugHNoNg57p/8gatyYiuXrWPGaUhPAhXowtM/HH9Kzk51+0rkrllVaW+h75m
	 EEbVJpop7FO/KxlWU+AO9ONABsx9nfHNPeVglRGn9v4Vd8wRscySZH04NtCcXWxV8c
	 u6XhYrUe8UA8zGxDAZBUh7rEWFO3nrVjl7QnMlWa/uPFxJe+85zHOeNLAw1jH319LP
	 06NNaA6IRl07aXUpZFf607cfznwtdB/UxrP+AGn3p59KUghQmxwlQpY0kAf8P5dmr4
	 5mHv/Nj6Wt8sfU7MLWXdK3iruN1aamr5xDp2Lf+u9VjCcqo5LaXhMtldic8EDzk3Qb
	 VOdQtEtSxdCXw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id C48EA240040D; Tue,  1 Dec 2026 19:02:52 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222328] xhci: ASMedia ASM2142/ASM3142 [1b21:2142] skips
 transfer event for bulk TRB before link TRB -> UVC stream (Elgato 4K X, 10
 Gbps) stalls with "not part of TD"
Date: Tue, 01 Dec 2026 19:02:52 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: michal.pecio@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: attachments.created
Message-ID: <bug-222328-208809-CboVc0d4Xs@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222328-208809@https.bugzilla.kernel.org/>
References: <bug-222328-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222328

--- Comment #6 from Micha=C5=82 Pecio (michal.pecio@gmail.com) ---
Created attachment 311645
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311645&action=3Dedit
A more complete fix

Thanks for testing. This is probably the best that can be done easily and w=
ith
low risk. And it now includes a PCI ID check. Does it still work?

If you want to be credited for reporting and testing in the changelog, plea=
se
post your name and e-mail to be recorded there. Apparently some people got
upset when their bugzilla e-mail was "leaked" without permission.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
