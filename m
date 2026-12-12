Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065166;
	b=n/Fef37UOfEB5P55oxAxLSRj6JTUOHKkib9V4LpwUdcMrDBgf8QtSpS+El7qbxEOM2pJ
	 CUmZooOFoZdKsOtBLSJt5zlY7PRYznc3IS7x1JuZxYUYpHvHgLm/wpJQt+MdxDHU4nsaq
	 +SubxUBhTB16YD9/1aP6MpVbMixJcgco2Nq+2fI0OLapGecCExW5AfVvzF0U9oAw3Yso7
	 tDaRC22SkRHkDEZlncb6o6LGyxOaGysHkxtkB7xVp/Eu9gtm1fa7RYGp2ll8++8EaDU8V
	 Bhypj0PLzafL20ekLBd5bYtFPoPi43Nx64sgcD7QzbuGbyYhnEajCp/HAzw0NqusPbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7PAYF4+UfzBv/1rVJQMU+h/M99/eRb7uFwM+/JHQszc=;
	b=hVoEE5FhtmbwvYFg9Fv2uVzucZsv6f2L9/6JK6Jtm4anmwPv6TqvKETsBt8sPJPl7aRQ
	 2B/qXic6So4t/etYbojDH2z6CORlLg7MEDcw4uqE7bb1hCP4NmNDLzzFmNHpzGuV7vU7s
	 ZuudBAB3Lhf9YCZsAT/+4lYhL47PTNrch4DPux1QMkukquOhZJEeqzmTgro2yHI/jf/28
	 BMm+v6ldlQtQWN+hlKBUHOpRDn2Bfz7TDL3PGwAkCGadmWJWQbQC5Qkm6u1pCH+Ytto4g
	 yUKqMJf+7y72AkcM12IdHWBVy4JnH9EKciucahkc3kVDXv5kpRgduOAQdo6LnC2vNLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Snie0UMP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDD0606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Snie0UMP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07C41F00936;
	Sat, 12 Dec 2026 08:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065166;
	bh=7PAYF4+UfzBv/1rVJQMU+h/M99/eRb7uFwM+/JHQszc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Snie0UMPXDVfWc5atvj1Hl9MCp0ovmNb7EJa0Jh0OjMWji9zi7ptACPPZS0u46QJc
	 t5ShLnREkaWBhd9rwf4tXVO0+wER8BBwQZSjcBH491rGfwygmdOd7uQQrZbnGbvdKG
	 j2BYYKZE6S9SMUQdKLJ/AkM1cEpg/dqYwwkYviIyYZFOEf8fkgovSyzjqBMI+Zt/k9
	 7YPhYYXeSMTkEcy+K4MIVxJLMyHoX87Xr0nFo1p1/NfiWBNgem+Je6KV5mI6Dsl+WJ
	 cFONS/4/jxFfmftN1UcVGUSKgbNWbrRl+RYo9pmfkhTwY7ufPmcp1tQ33xUUVYy6My
	 fmq2hy31wLBiw==
Message-ID: <sashiko-outbox-265239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: aspeed_udc: free IRQ before releasing the
 DMA buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_E0C0A2744C4441B061783EE3587ED420FD09@qq.com>
References: <tencent_E0C0A2744C4441B061783EE3587ED420FD09@qq.com>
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
Date: Sat, 12 Dec 2026 08:46:05 +0000

> ast_udc_remove() calls ast_udc_cleanup() before devres releases the
> managed IRQ. As a result, an ep0 setup interrupt can cause
> ast_udc_ep0_data_tx() to write to the shared endpoint DMA buffer
> after it has been freed.
>=20
>   BUG: KASAN: use-after-free in ast_udc_ep0_data_tx.constprop.0+0x37/0xc0=
 [aspeed_udc]
>   Write of size 2
>   Call Trace:
>    <TASK>
>    ...
>    __asan_memcpy+0x3f/0x80
>    ast_udc_ep0_data_tx.constprop.0+0x37/0xc0 [aspeed_udc]
>    ast_udc_ep0_handle_setup+0x41b/0x4c0 [aspeed_udc]
>    ...
>    ast_udc_isr+0x2d9/0xa00 [aspeed_udc]
> [ ... ]
>=20
> Fixes: 055276c13205 ("usb: gadget: add Aspeed ast2600 udc driver")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_E0C0A2744C4=
441B061783EE3587ED420FD09@qq.com?part=3D1
