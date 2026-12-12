Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050385;
	b=Rfb9cx9cwBFaEbdXlDqnqz5jZJlqJvVydBFPVAprMUsQ4BYDxj2b+6uI7jVOBrFXtar5
	 GLDUHqB3dvdC9QvY8o33C8rHqrSzIYfTTjjx94RpCJVfTo1ND7CrnQJXAaeWSI2kcXPdz
	 aHmBhdtJw5H7GVpf3MHI2hJiP0gMQyaAjqTOwoTur9oL1EqtNLZPanfUcGjCO+mTDZPlk
	 lHfEu4d/Da3udt1Lq1AGxwDGRymkdeVDylH4YGIidDFiWb6BvXHSw74KAjz0+2jyMZXNu
	 YfwxuaT3zTCi0XZEi4E59gYg2zQz8hCN2vOeUezXqFpgyH7DOShdjwW4honcp/ECvcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050385;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=uIY6LPKyVgY8avjb4P6Je/G1VN/t6nH/gqc8UuR+kEo=;
	b=BF+s1a3E9bvwTGdDuoK+fyGrfUr6/mjCzxJUX7RdHJLKYCV6ze0CRSnIeVJMAQrPo073
	 BplzBYy4uZyW2VtUg5Unozo37Bsi7f302cHpRpCYO8sm1wWngOLTLKu2zv2/tkf4nGJXU
	 +22uAu8SEOFWnN6cG9q8HsHaQB5ew081NrcCi4JH+U+E7EzWK9Jo14z6u4uB/WIkprfEo
	 xWXg8FGqs9NggeJUdu4HBh9yEv86NUgJrnwnfeGVEMmQhB5Y7wSL0+tLV8XYxirtZLKO8
	 cgBZuI0a2ssU6fDdOu2HFDhDQcLAJ+8b2xP/A0fm/kpyN0P53qz0Z/b8mLw25tZTnbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhRe6VNm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA720606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 04:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhRe6VNm
Received: by smtp.kernel.org (Postfix) with ESMTPS id 714BD1F01565
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 04:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050385;
	bh=uIY6LPKyVgY8avjb4P6Je/G1VN/t6nH/gqc8UuR+kEo=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=XhRe6VNmdLJ0oEIHeZsG1viT4EsiER4/eqGEuNXMIzT4RuS9Os45BqZ00CuYXI4fI
	 qPhLxMz3im64EodeAVdlDWYg0ksaFVtKWH7XesdoiQJ0ckofHnfQ0AFvDmiMXR1bJs
	 0qpgeFI9vxRLPl5/8l8O4la1bg59rtI1BSUE3FKmt2s7vxCCpfme+OaFAPI7BIpguW
	 lddFnEvE1v7uBPY+kNHdVI+9cDpvsPxyN62xodrHLfvjG15TXGG/hNDhpIzGapvrdS
	 WibV493PrBJ9hXBqGaQaXbSnPVq0wV/MPMMGWzhYGrKiWdX71t3hEdmYMBJeAcDNd6
	 lTOQLILzLMKlA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 68DD5240040E; Sat, 12 Dec 2026 04:39:45 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 219977] usb: dwc2: memory leak of hsotg->regset
Date: Sat, 12 Dec 2026 04:39:45 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: daway320@163.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-219977-208809-YTd1LNCXhr@https.bugzilla.kernel.org/>
In-Reply-To: <bug-219977-208809@https.bugzilla.kernel.org/>
References: <bug-219977-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D219977

--- Comment #4 from Wei Huang (daway320@163.com) ---
Hi kakapapa2,

I need to correct two points in my earlier comments:

1. The commit ID I gave was wrong. The fix is in mainline as commit
   5f56bc090804 ("usb: dwc2: debugfs: fix memory leak of hsotg->regset"):
=20=20
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3D5f56bc090804559f56e4a1fd950ae2a24cf36518
=20=20
https://lore.kernel.org/linux-usb/20260909021014.906548-1-huangwei@kylinos.=
cn/

2. The patch has no "Cc: stable" tag and no Fixes tag, so it is not
   backported to the stable series automatically. It first appeared in
   7.4-rc1, and none of the current stable branches contain it.

The description of the fix itself is still correct: hsotg->regset is
no longer allocated with devm_kzalloc(), and it is freed in
dwc2_debugfs_exit().

Sorry for the confusion.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
