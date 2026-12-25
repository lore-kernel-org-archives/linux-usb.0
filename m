Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229606;
	b=2zZn785pYsaFScodgEl4ZrvRtQBDTuC8LZTKj8PodOAbhwkKR4x07qjdCSIKiialunva
	 XvpP10NA/vd4gvU3gJGVL89AI4tl50CG0XN7kPk+/mZ9hAyX8tuDjW3NbpGc6QvTJz0eN
	 saWv+NfjZdsgHjGDQC6ape9Z9OrTOYbW9eN62mkhy0oh2kvKwnra1X8KCOiAoJK905/0A
	 WKYzU2xPxlUQZrsHL86XF4jjoBhA06k9J8op9PpvFZjYil9CJxbK2QQ74zwOPc55TiwOG
	 X8WYZ4E77G9egnElu1953Irtx17FyDhzPLxWWsMlgn6rd6k/ufMdb3aqu7vfmy54jCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YUGNKDSHgH/ek95Jze9NF5ZH4QZ5celcq5zOQo9MuTA=;
	b=bPvmXlttJFKws0L47PLMgqwmeifV0jyO3FP7+fDtYAdh7fspswgAtDTlj1y6jaCc7+4F
	 gqQWnhdPPbz1z/pD1fUJKACADCpKEpTRbcZDVDPT6C9o1H3UcWGaz4Qbpt2ZkowgcwEwB
	 7H8iqy7SmVOnBqkhAbw0BAto3c1slId/lc6YzQbRr6hOqOFiXCgL0mn3rlR0s9KDbnyos
	 XIN4KtKUjLCQUVNEAeI5gXwNQqJlTHF1spk8sYYeSC4y6KbHIb/61xbArXRka380X2QoZ
	 /AWE4WU6aM0kzwyJADE4vr74LBj+kYDI/azXC4W52Td4q/VmKhhSwkb7pOyaMCeEUoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NK2o8ppZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13077606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NK2o8ppZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0F31F000D9;
	Fri, 25 Dec 2026 20:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798229605;
	bh=YUGNKDSHgH/ek95Jze9NF5ZH4QZ5celcq5zOQo9MuTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NK2o8ppZmPLqNuI7Mg6BckWT61BZujerHh1CQdiXgt4fu4qr1DN6cZZZ4vTRuzy6i
	 Cfb60Wuqak89bNSjfdqZRer7bPzj7F6J/LGVAIuUGnx39O4IA23bzCFpBxI5tWpNGY
	 9deTKyZ/UZrop+gTQMhER4nIInEnV1528f5sOGyJpgOHYCA3PBFKgOUDO1JJQqVUEk
	 varcqozR7Iv/IMTGAuZYsKNhbqA7+y02Mp2lrr/G32H8uRExghFa7l68w0KupXRGV3
	 QC+Q0EP1+gDyKV4rtobXSKyZx/FaRyQMuynRkuFrp/r9W17oREpigKVLj8SQaS9irn
	 KDyCToFYnanow==
Message-ID: <sashiko-outbox-288431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] r8152: Initialize the read buffer in
 generic_ocp_read()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weidong Wang" <weidongw@illinois.edu>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261224-kbug-l2877-v3-1-6d078ed478bc@illinois.edu>
References: <20261224-kbug-l2877-v3-1-6d078ed478bc@illinois.edu>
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
Date: Fri, 25 Dec 2026 20:13:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] r8152: short-read check in get_registers() bypasses error
  lockout and reset
- [Medium] r8152: zeroing buffer in generic_ocp_read() conflicts with
  0xff error fill
--

commit af98ceae2169f1aa89568cee88262b0c31b6d4c3
Author: Weidong Wang <weidongw@illinois.edu>

r8152: Initialize the read buffer in generic_ocp_read()

This commit zeroes the caller's read buffer at the start of
generic_ocp_read() and fails short USB control reads in get_registers()
with -EREMOTEIO so they receive the 0xff error fill.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index d3bb7ee9c9bf3..631350c5bb85f 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -1380,10 +1380,13 @@ int get_registers(struct r8152 *tp, u16 value, u1=
6 index, u16 size, void *data)
>  				RTL8152_REQ_GET_REGS, RTL8152_REQT_READ,
>  				value, index, tmp, size, "read");
> =20
> +	if (ret >=3D 0 && ret !=3D size)
> +		ret =3D -EREMOTEIO;
> +
>  	if (ret < 0)
>  		memset(data, 0xff, size);
>  	else
> -		memcpy(data, tmp, size);
> +		memcpy(data, tmp, ret);
> =20
>  	kfree(tmp);

[Severity: Medium]
Should the short-transfer check live in r8152_control_msg() instead of
get_registers()?

r8152_control_msg() treats any ret >=3D 0 as success and skips
rtl_set_inaccessible() and usb_queue_reset_device().  On a short read,
get_registers() fills data with 0xff while writes remain enabled, so
helpers like ocp_dword_w0w1() can write garbage back and wedge the adapter.

Moving this check into r8152_control_msg() would enforce the lockout and
reset path for both reads and writes, including short set_registers() calls.

> @@ -1421,6 +1424,9 @@ static int generic_ocp_read(struct r8152 *tp, u16 i=
ndex, u16 size,
>  	u16 limit =3D 64;
>  	int ret =3D 0;
> =20
> +	if (data)
> +		memset(data, 0, size);
> +
>  	if (test_bit(RTL8152_INACCESSIBLE, &tp->flags))
>  		return -ENODEV;

[Severity: Medium]
Does zeroing data here conflict with the 0xff failure fill from commit
f53a7ad18959 ("r8152: Set memory to all 0xFFs on failed reg reads")?

When RTL8152_INACCESSIBLE is set or kmalloc() in get_registers() returns
-ENOMEM, callers now receive 0x00 instead of 0xff.  wait_cmd_ready() polls
!(ocp_read_word(...) & ADV_CMD_BUSY), so 0x0000 makes it return 0 instead
of -ETIMEDOUT and lets ocp_adv_read()/ocp_adv_write() falsely succeed.

On -ENOMEM from get_registers(), r8153b_hw_phy_cfg() also bypasses its
data !=3D 0xffff check and writes 0 to OCP_ADC_IOFFSET.  Meanwhile,
rtl8152_get_ethtool_stats() still ignores the return value, so ethtool -S
reports all zeroes when inaccessible but all 0xff on USB transfer errors.

Filling data with 0xff on error paths only (and checking the error in
callers like rtl8152_get_ethtool_stats() that want zeroes) would keep the
0xff convention consistent and avoid an extra memset() on normal reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-kbug-l2877=
-v3-1-6d078ed478bc@illinois.edu?part=3D1
