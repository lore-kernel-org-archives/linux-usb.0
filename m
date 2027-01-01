Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836451;
	b=KhmrjAeObAteifPAPAoH7UIzYz2jirz7zJlgF5rf1U4H1h0ipb1Zml/72rQV1L2/jXkQ
	 gF+55ss23pCJthPi9VnK8MQEDAmEjAA6sFonYU4j8xEN6ERvwZZl46X05fIgxyTo1yyu7
	 c5NpoJObtECNKm2x/C0V7euDvJOgMVAvTdCBgblMn5887DESpI32uo6TL0gJIVoCBDZyG
	 vXW6tsWTO19z4fTGaQ7KhXUeJwooYwjxXMf1i7IBIQHSJ2cMJ366BvYRA6w6vEX12qOki
	 KrqEhUHVyj1r9tWnc8wvRVTPpLLk+t0cvgRVuFLP1E5bYC/R7sImO9eVsVfybSbm8Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m/vq0JvEUxU+Ipzz6T1RNsY+1PX/2W7dDw3+qLjL0yo=;
	b=nYVxZP6D/mLk9XM4QHEoxC1Ek41gVgPCysyHRWhrex2AKl1RsH9r7UaOb47lfT1Q9ZKJ
	 jw5Bk8HznGu+mKN4Xft0RizZR3EdVbSqVQduukJ/V6U8vwvrZrmrhGr854De2WgegxvJF
	 1m7vn1mJ7gdmOb6uFQ894Uotlwno+6mRHMIImvkWKGXkXP/G4LqIVEN0fbmCT3Pf8dO9n
	 VyYHRDFIs6jI8RaNV4vDqyle/DiTRk3rpxK1x0g/5YKqiBOJgj6u2LbiegeKNlFh+V5yk
	 ckTPqDwn57gYjtq9mcFP/YUDyQKIQOCa3DpLdPb1iFaQ8hyB6lWPSnAJ5hMEW30zgaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpDUaVO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CF9606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 20:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpDUaVO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07BB31F000C4;
	Fri,  1 Jan 2027 20:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798836451;
	bh=m/vq0JvEUxU+Ipzz6T1RNsY+1PX/2W7dDw3+qLjL0yo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kpDUaVO32h1Vz13z1e+jmOd9y0GY/8C7i7Wn9dUEvD7vBRQ/SVNrbtiP+hal0QEgv
	 +xp8MlkDK2NE5upcQszixked21DExSNvAN7wR91KA6I6oTNQKsbzkejm/S9xDlAZBE
	 QvxCXiNMcTZcZucMwc0a8ErYTkUG7tvj0xDiFO9pDE1iOHqojqVZlsscfTpKAg1Bnz
	 /Q3MxlQP7WV/SLKI75Gh20rM0mXVS++XHHaTc8cwRmHzG+eT21A3EFtOq8qwiOblt8
	 gMLHvjtMLuRuhFPUfvoWP8o6z+0UjQ/qDX9eHqnqPN6WGmuIcwzVXII9Lc9M9ZKElt
	 9fVW5IrmSwgxA==
Message-ID: <sashiko-outbox-295008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_eem: limit pending echo responses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270101204142.16902-1-bugs@stellman-greene.com>
References: <20270101204142.16902-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 20:47:30 +0000

> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> eem_unwrap() queues an IN request for every EEM echo command, so a host
> that sends echoes without reading bulk IN makes the allocations pile up.
> Limit pending echo responses to eight. Echo commands received while eight
> are pending get no response.
>=20
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with Claude Opus 5.5 and OpenAI GPT-6 (Codex), and
> this changelog with OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I
> reviewed both of them.
>=20
> Fixes: 4249d6fbc10f ("usb: gadget: eem: fix echo command packet response =
issue")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101204142.1690=
2-1-bugs@stellman-greene.com?part=3D1
