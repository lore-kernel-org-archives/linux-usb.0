Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650483;
	b=q1tg7goJI+WqfIq7H6lWe3li7IAQZiYx7Buk1wlLw0scmETXO43254A876VXqExkNSDL
	 r/PwLROH8Lch+GEqqcvwyXs8QxCR9gtAmLO9mklmypTRu/VxPRwDMp+MTS+c5wcOGyUlf
	 QhpqjFmstReKMRpSUrA7t/JuWvMC0yEFhFkjRgIghDA7WAVzhqyOk7ky4Xvct5X2d649P
	 qQsIWL/6NsDVDx1GDkrvzEediz6xgWi7moKSgMHA7h3smRLapzKCRw9GZESEvhGL8oax1
	 pYk9RtXxtZtWOd9SHmrCLCUe/4J3hQ9ZZswvirVZCSNgwZjM490WxtT4dvouEVYfzew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650483;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=rifuCjD8PLyYWCTTgNXedpRNS/t+uB7OO9iQQWImBpw=;
	b=tjTn+pwXZrYnsuF8De3N95CoxVprMs9aai5DqxRyX6WUthheeDri9iIgNrhSklo+Qktd
	 RvZWWZRXUFI3azP1pAqcZHm2szQhpPu7UF/vsWFiMr5H7M1QvniYPJOAs22fLdBz+WV2h
	 /xq81GPsNYAZpq09629D8v9hd3yd0qKtWagH0XLZ5CCcTHhYLfpCDzDeJOTdnL0FwcwPn
	 Vo/6EtytGNGIIg9lu/97KKHsR/0kj2uf7IQwtRKtdxDU/iBA+NoWzz9Do8p3+TZeOXQU+
	 XsQ1CuYCgPS7Ko2vQnUkmbGz4vBBc97LEmHTqcA0ECh9gsPq+WCGpe0tkDONj7g9+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeqHOdq7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F40B606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 13:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeqHOdq7
Received: by smtp.kernel.org (Postfix) with ESMTPS id 5D07A1F00936
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 13:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650483;
	bh=rifuCjD8PLyYWCTTgNXedpRNS/t+uB7OO9iQQWImBpw=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=BeqHOdq7yfZ1RDQmxOtkkx6t6nPbIAUd130b16pAdM8H8l2EgvsVrgAYVV7xGxAUr
	 DGN4kjM2yczgnuhxmGbUnHLqIFtsCs8N/bl40pSr5mLAvow3aJgF70vt8DGjGUtA/X
	 P+HL2BG5kw7wmP5Q0D7cqusRmFai+c7o/DCECeI/jQCRR0E+lCQ5oS1+cIDK3D9Xde
	 blwmOAnk98BBp3BFCo47f90hlW1APVg6i/8HCUk4ZsRFjM+Yic195gI6jasLsTiB/d
	 v2Q6TQEo9bupOSO6qngQrhPtc6CLbcYRN145DzGlr6AZTe8imNKJngA6j9Iao6iI5S
	 g//31JcYf3OkA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 59E2F240040C; Mon,  7 Dec 2026 13:34:43 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222360] igc doing double free_irq on resume causing USB to
 fail.
Date: Mon, 07 Dec 2026 13:34:43 +0000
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
X-Bugzilla-Changed-Fields: attachments.created
Message-ID: <bug-222360-208809-yycdLTpshQ@https.bugzilla.kernel.org/>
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

--- Comment #3 from Patric (pakar@imperialnet.org) ---
Created attachment 311696
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311696&action=3Dedit
dmesg from 7.3.7 with dual call traces.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
