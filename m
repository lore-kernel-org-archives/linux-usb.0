Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227839;
	b=hob3g10nEjLnEt9Go8Nb60xV4cGAl86LojQq7KzkloHoG9gl5c2FK7YaR+M78k5SvJM4
	 IscFGMwtIJJ/BMd50MJ5yzw4Uyx+jWGlbPE1rdS91r8U1rGXHBMnRnKTxlJnNX4v4HBMw
	 sGkWP13pqOtb/c6sr3p0WquUdSYBImiPENOM+5g4G0tio2SULTQasiVpPFYUqyiOnUtJz
	 6wxbGtSwQCBODK2IfwUJjLswzqsu5XIA3StihqFv+rAtL6fAKnK5DHnJFT2ltmHjDIGfx
	 F7nIvTmaHt4I4hj3J3rHDB8Agkex20DXF8M1QAW98qJ0x6uusialhWKy7oiYXdQvQeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227839;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=qae+dllZD5wAcklGB0zdlU1AaMByeGgQldJHpD6vPq4=;
	b=kltRgDK5ahlEZxkKe434tx8CRVGurxBU8QALVWLxujuycmOA2+5QCl1aj3KJqJaHTSv0
	 O6ivjNf32rMm2wDYpvZCHjOxGxnwQMRpl3YaYqc/f7mQpSwEx7gpRXFIpZy7WGNIoZ9ke
	 hgFhKk8s9LyZ1tZ754SsQ/bejXwWFnCdACq88cNq0vPItnKo+SMwgfneFbvTSsAmjG2sy
	 plt8uBf/Gcsk3g5RFJPnetqHkUfTCAV9QVRkuVhg0G4uZ1nUiGZgKZx1wwu8e2hShvZxn
	 n8lfhEu3XuSLY3O2HrG6wC59ZZnvtvPDfHJpvVTMbewpDK+E3vcBnQfMnw8gIiJvVFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqECaCCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF52D606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 16:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqECaCCy
Received: by smtp.kernel.org (Postfix) with ESMTPS id 5C3651F00893
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 16:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227839;
	bh=qae+dllZD5wAcklGB0zdlU1AaMByeGgQldJHpD6vPq4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=RqECaCCyyi17+7Mltj3ilrHwBnDiP449TfAUPGi0vaiGl8JXvza66Uua4RxP+1qR7
	 zo/ssIUAt+cZA0plnYXJOx10gzCb3pBl3MgVXVa3pwPb+c1+CfiHf+oHSYExAWE9Wi
	 cjWMXLxjpVhQBCCQkNFsoh55BIlmzdU6JWJ+As6cvjKQ2cAJsLJFZggAT61Gqf4tIg
	 bgoOVN1rQQUkVyKX5KKT52J0rIAqq0P5HXuzwJF5fx2H5ZYyohP8bQw6eR/t/+te2T
	 nAKu8VHuBEDWtGL+wQ/PJ+esRNJ9ACsaoghBWl7R/48xK+zQnGxDHuNUbcTYZE/YYT
	 Tvl6KCMdF2H6Q==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 591BC240040D; Wed,  2 Dec 2026 16:10:39 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222348] xhci: dbc: permanent "failed to queue trbs" wedge after
 254 TRBs (commit 7ee645963075 never advances dep->ring->dequeue)
Date: Wed, 02 Dec 2026 16:10:39 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: mcboyle1865@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222348-208809-vlABY75xzt@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222348-208809@https.bugzilla.kernel.org/>
References: <bug-222348-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222348

--- Comment #2 from Matthew (mcboyle1865@gmail.com) ---
Thanks Michal! I just emailed the minimal fix patch to Mathias Nyman, Greg
Kroah-Hartman, Niklas Neronin, linux-usb@vger.kernel.org, and
stable@vger.kernel.org.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
