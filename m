Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354695;
	b=celD5AUACl4gWrcMJ/1xPAS4R1r8F49Fd7ZRrrWRTlj3gOPua0yNwnlyoKaBeEmjr832
	 g17cg8akDdOF/Ydil4NnM74JTfvWaBFfETDhpS60RDcUQd2djhcDYawHtjQ12e1tpZyUY
	 zXo2kPblOK939Au/JoJExrohEnkYP6AOW517aLV+SPRaAtndNpejnFtyQLx3GLCA67+jP
	 otRwTUwQrc6fNmPMMebDB3bIViOICEDoCMwBOE+u1Meo+LvdplCVcKttCea9YpUhc2T4p
	 2SaTSWxFEXtxlwZ5rfztv/ECWqO0W3T5sK7cllQy9hh1y03KTeQCgVrucn6JwqhSBbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3kquLybgISMPiD4/aM5L/ai2puhlwdsQ0tRPa61SYDQ=;
	b=ZTzZiOPTdl0KLh7tk336WMwt9YtF8GVHCatZFt7ZNN3gUhSsQiFxu38b422MqXRx7A67
	 Eo7BaZkXMrY48VWgqrpw6g8QCwZYNRkPEnr2CiKJrqb0TG2M5ZUX2hl7hK/1/bKH2ZQVw
	 wDrYXy3Uu7QrdifjT5W3B17T4kzZSz1oZpXiyaw0Gn3e+MbFk+EzEeB6ezNgKXBfpS5v0
	 1Twgrib+jwycMujdnDpQO82zkJAy/tudTjsMjtb7f64hM4dNKymskUWZhOf8qGKv81v9x
	 KoWdNUpQ5MaGoCHOowBBh0uHGL/tTmMob5FigGR0hWAQUgcA2KqVaJWBRU1Mj+VaJMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Us4ntaNT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D337E606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Us4ntaNT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 599D01F00936;
	Tue, 15 Dec 2026 17:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354695;
	bh=3kquLybgISMPiD4/aM5L/ai2puhlwdsQ0tRPa61SYDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Us4ntaNTeug6asSMEqjQWQzSwSvSL8GG9pSrnDsQKFiXlUS4Z8SXFzupewPU6m8c5
	 LLzm0q6qeeo3vj+PEi9EISNanRbOCrcPerJjLFJgRt+XK2cHMLsnO1MvA0zkBdZHSz
	 a8+5S/i1OWW9VOQzfS5/nEcPQtAjrcGlUvNFkknAIfPKgAS939Hh+ferjZ/g2RIhk+
	 wrewMSRVeCPSNT00gbekJQWXJh4hdMParbgIlMb2z3NnYWJY/pZHFjbuW9dv+lJE04
	 FrOC+MFh1UTxqzSmrWuHHT2vfT3wneiR6/2A83d+tvNWVZPm/I5JqEkdiRBj96BzUT
	 R0x018NRmZvWg==
Message-ID: <sashiko-outbox-271136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/3] net: usb: ax88179: Add PTP data
 structures and definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214-ptp-v3-1-6c4e3f343c31@birger-koblitz.de>
References: <20261214-ptp-v3-0-6c4e3f343c31@birger-koblitz.de>
 <20261214-ptp-v3-1-6c4e3f343c31@birger-koblitz.de>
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
Date: Tue, 15 Dec 2026 17:11:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: usb: ax88179: undisclosed ax88179_write_cmd_async() change
  in commit
--

commit 8664e34c2a0ca8e291725a9610a946fbd79ab039
Author: Birger Koblitz <mail@birger-koblitz.de>

> net: usb: ax88179: Add PTP data structures and definitions
>
> Add a PTP data structure to ax88179_data. Define the registers for
> enabling PTP and verifying support for PTP on the chip.
>
> The registers relevant for PTP on the chips have a width
> of 32bits. They are transferred over USB as Litte Endian.
> Add ax88179_write_u32() for the register writes.
>
> Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>

[Severity: Low]
Should the size =3D=3D 4 branch in ax88179_write_cmd_async() be described in
the commit message or dropped?  It changes 4-byte async writes to byte-swap
via cpu_to_le32s(), and nothing in the driver or the rest of the series
calls ax88179_write_cmd_async() with size 4.

In drivers/net/usb/ax88179_lib.h, AX179A_RX_PD_HDR_CRC_ERR is an unrelated
RX descriptor bit that is unused across the series, AX179A_RX_PD_PTP is
omitted from the commit message, and AX_RX_BULKIN_QCTRL has an unrelated
formatting change.

Also, ax88179_data only gains a forward declaration and opaque pointer
(struct ax88179a_ptp *ptp) rather than a PTP data structure definition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-ptp-v3-0-6=
c4e3f343c31@birger-koblitz.de?part=3D1
