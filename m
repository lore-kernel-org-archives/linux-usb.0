Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584856;
	b=y+T0NaFoSi+nzIp8iOg7Lp5S1KiiAT9OXkLfsc8Wm3i1oT3K13HDYtI2fWwzmgzwpywQ
	 3JFgAmIMhnu+3Ga+5ZxSwsjQChoHIBfprPybVrsYI32CJcWFLQwRp48bNa4hK8TZw9l2k
	 CsR9rqn8BEOCjAQXS3cNsVBAaR9qY9nkTxL6pG/8L7tlPXB0M2rEHsEwmEX7HioWgfxCv
	 BYZWnbONzLmyCxg9dr2tBYoRcvHoguHksqBYZYljcwgprNTPn0LHkgF7vB81cUvjvjbB8
	 AB3Do3Gbqri38q2ieZEd4oMq1bQfe3KrC3ypG2eCnt5qDPDM6pCvrJEtHDWzWhXcm8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584856;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=ZuckVe2elNWuomFNQcg30zGc+U9mSxwSiqWIOlPCfEA=;
	b=aulBbxkUAUHYkh3LJVxhqat3AEiTJhB+GkbPdx434h6v8zaSjQqYBlGl1hvUZA8XrAzH
	 fpK/AFFCAWDeRe4xbpVIiaRrPrGGmiV5IlMe+VfD+a0TheWyHnVn8SV9KRDq/AmgTl/ka
	 3g5bWrKh/9msgwOZWunNXGs9TNJPTfBENxdzL9OdLRBFAEIF146RMe/PITDZZh4maUFi+
	 k/KjVgm25SUF0SgKMWwMvp5k9C4lcTws6ynktMthLNpSWGUdmVafpCi6DC2+zF8aesT9p
	 Aj8nJY3F+OdAsWzSzxvwLLjRCNb18gjd7ekhX96eiRW8d2C23dxzNB9Vmln76MbdMrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Plf4NRCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A36606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 22:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Plf4NRCw
Received: by smtp.kernel.org (Postfix) with ESMTPS id 7F4921F000DA
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 22:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584856;
	bh=ZuckVe2elNWuomFNQcg30zGc+U9mSxwSiqWIOlPCfEA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Plf4NRCwORmyPOZN9Z/vQLwmNLeyD6wFh7vkNqoSzNJx5NmZYQ83P6BDnZCrm1tjH
	 Pbaqjr14ibRnKWsI+F7buc7UeJKAesMASoqfL59oZGXijEHl/8O/8xId/KhDhicLym
	 NWhTfkLx1g0KKNpW2MCb0wcqGkulBrBE4mFw2Phqxzs34ntG7kxQt0Ms0Pd73poce1
	 3mxOq1yIeSZ63Dd4+QCfbJWZ0VV86cLHwU/uvR0ZDPBI6/J9d5GR0mH7ZlszjB9pxy
	 NeRvXvhtbUn0B5yYhbbbWJu51N8RkRg3toU+ylZJ4uSYPqq25WgJfP5g0dpW3tX0id
	 QEgBa4in0IgKQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 760FF240069F; Tue, 29 Dec 2026 22:54:16 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 221340] uas driver hangs and causes usb reset
Date: Tue, 29 Dec 2026 22:54:16 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: DaisyTheFoxxo@proton.me
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-221340-208809-zslp7mmx4D@https.bugzilla.kernel.org/>
In-Reply-To: <bug-221340-208809@https.bugzilla.kernel.org/>
References: <bug-221340-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D221340

--- Comment #21 from DaisyTheFoxxo@proton.me ---
Been a while and I'm still having this bug on v7.4. Though, I've isolated t=
he
issue further and found that this bug happens on all SABERENT drive adapters
(Happened on SATA to USB and NVMe to USB adapters so far. Both from SABEREN=
T).

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
