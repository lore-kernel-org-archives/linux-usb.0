Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227884;
	b=rsTfXD5gX3S/zLg2TNezRTTBSvIuBup1Oaj3rCALYsWiX+N1fqZjJncdV1wBqF4HDC4E
	 0oOJjiwwcwqjracWf2IVtF466sZPGM9HYe4cqbVvIhb/w+ZXvnEE/V4Y54dvAAk3owsRx
	 cjXMbT8nbgc231okbyBQrhnJsKl1CdAhdpwbd+NufhFI7d/ouXg4I0FQIcwjtpKGxbdSK
	 2N2JRrGoCn4Z+5B/0aYzSc/pv4VwmYOownkyJgAQKeQO2/5wiCLG9YK+aM1jRcq7N7zTV
	 J5AJrR1RBSH3Y3TjxcwfPM3ewNbQvo9EqVveEQHrw5c0QGPRu3HWB7+vlK4S5jM6caA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227884;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=rkRYfXb0AAhVNmm0YwsNYJS+I/0f/rWEGD8eR98boHE=;
	b=P12A6wAlsrBGtFarR+37EsK/Heo5pX0HXDt2PcybPWODRCYvNHaAMJS0fMWLeUefBfWE
	 grV9yYEfCxWBqLfgZYXfbjoTf0oi5P4gCL9ahQPyQ8ADBIfbFrqDC+BQmFdijwV858Vww
	 XhmUDbLs055plSMcA2nsxWtNJd/e5QhjOwm5xUka44LIt5i5LKRY3dzZNLlgxs4ozJiVF
	 gItHUKW1aCwZYe5WTRFNFnjNuAJJWJ3JB131KzyXOXpStCkE9FunbWkcWMGrcwWcsjDbe
	 hikALg/wNC5MyPHZ4J0WsewV2FdgvrMP03CX4nWxpvjrZps6ie0S6B4sjTX9m9sr5oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj6JvSQp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C64606A329
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 16:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj6JvSQp
Received: by smtp.kernel.org (Postfix) with ESMTPS id 992091F00896
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 16:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227883;
	bh=rkRYfXb0AAhVNmm0YwsNYJS+I/0f/rWEGD8eR98boHE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Qj6JvSQplYc4TK4K7GRoDsO3ym6CV+LCJaOQxC0Y3reY1ZBS448kG5l3Z9D1L6V11
	 NlBRlhpBG9pPTQInfINpFOPKjV3Wj949idtOF+HLEjODYqvb7kMjGM6mI65HARd9JU
	 uh1VZwLaX6EWIR4qVqbsJ2Z8YRD7hbGX2XOl/Xje/B30cugFdcmM3+ACLH1gLc8e3g
	 a7cswrD3OL+NAzhUWxsiw6M3JNT5asYXyjvGkmCwf3x6hhXHFAXOeslfgGarDapd1G
	 1ZdSJLav6FkHGApTAO9dDwubNvECs7Jp+sXP5pHRD07kiFTfUXe4KNASe+LljTCkrR
	 Omhdnt0grnpsw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 8F969240040E; Wed,  2 Dec 2026 16:11:23 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222348] xhci: dbc: permanent "failed to queue trbs" wedge after
 254 TRBs (commit 7ee645963075 never advances dep->ring->dequeue)
Date: Wed, 02 Dec 2026 16:11:23 +0000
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
X-Bugzilla-Changed-Fields: attachments.created
Message-ID: <bug-222348-208809-wEZG9bPkQQ@https.bugzilla.kernel.org/>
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

--- Comment #4 from Matthew (mcboyle1865@gmail.com) ---
Created attachment 311650
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311650&action=3Dedit
patch  2

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
