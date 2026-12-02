Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200442;
	b=ff9tTeB7ZQcAk5mE93dZvPu6NXCPZ0/3RFYrzPl1G9krJgvmFGfJflzdhfMiO5J2btKt
	 hFfnW/t6aHl4LeEjF/K9TFib3OgeipYkEOA2asonlbhMiep8ca4XKCoCyAEGjEoudB9FQ
	 w5WLVl3fw2GmPAr1KtbCKOpSK7nU6kkbV0kEVWBo0FqC3cFIS23SL49zIDHeKrvGxnMF4
	 QXGxX6SQAhBFwjXboyRcTSkV2erRSBPXK+Tt5S2d8M2tE29YQFWZQsFwAbjFEt5kbqyIa
	 rkrE+1I+/NlkixYqi4SFyPQvp/X4AQbr1aY16wkX6yWcYK+g1IIKlKT4qPejfcQoiPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4e59ptUNNaWOMqmZNUZenyZeON3+RBcGSC5S1jikaVg=;
	b=Dg77Q+762LrKS7P1xGJF/iwySs/1w3jqRG7gBiPcna9fsQc91eMDGF7Fwx1atMkl3+6z
	 IHvnOZIQEeqsB4YzFJM0mayLUvfr+et99ULrIcyBkBi++cn6KqFq5x8996qDmkvQvwbyu
	 1ZODKREDbjRdrSWrPgByy6ZEqyXz/vja5nUfI6kVm0CcLUdPVZhdI+FLdsvrzinTVkun3
	 sim6Lgj1uGprJ07YAkIYDVTNSdsvchtWVwTnCfObP5H1BSfm0qlle8h0aXXCjT29Q6oPd
	 MEd7+xMhU0n3uNSYayhrVx1vmNMGR2WnjpgSte4GiJ5Yz1pdSAD/pJj0qAL4wZUb5bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZNVJjeS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE8E606A322
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 08:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZNVJjeS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07A01F00893;
	Wed,  2 Dec 2026 08:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200441;
	bh=4e59ptUNNaWOMqmZNUZenyZeON3+RBcGSC5S1jikaVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kZNVJjeSKVmtqL9+Bj5WQnmwm3OC8y+HI9luy0iPGRvgRqG6mjXZOzANJN+71sctm
	 f+QonKPa7sSranX6gBz6xBnP/mxiVU8sHlxglgmDC4Vtx3WuSpZanUq5taVk6iWraR
	 ypUbRr2mppKkNWu2+EYJDtVZObblh/2r3NRu1/toD+zss4bUhw06lUd+0C4a40Kgfm
	 Xk+oeLkcoOWo9uTvM21gCMyV+1/JB+YKv97iTlDrbEIDLDigzLk4S+R+mZfUub3jHY
	 tbO/V3XUaOqWJ9VB2bkV53EFi1ZgckO5rlo6b93pdHRH/uKStpv5NXfeFbRh7dxfI+
	 fWxtt9KttEv8w==
Message-ID: <sashiko-outbox-245212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: chipidea: ci_hdrc_imx: link to usbmisc to fix NULL
 deref on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth R" <ragaprasanth@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261202082820.3764321-1-ragaprasanth@gmail.com>
References: <20261202082820.3764321-1-ragaprasanth@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 08:33:59 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> ci_hdrc_imx uses the usbmisc driver data in suspend and resume, but
> nothing keeps usbmisc bound. After usbmisc is unbound, its driver data
> is NULL and the next resume crashes. On the i.MX6Q SABRE-SD, with the
> USB host port runtime suspended:
>=20
>   echo 2184800.usbmisc > /sys/bus/platform/drivers/usbmisc_imx/unbind
>   echo 2184200.usb > /sys/bus/platform/drivers/imx_usb/unbind
>=20
>   BUG: KASAN: null-ptr-deref in imx_usbmisc_resume+0x34/0x2b4
>   Read of size 4 at addr 0000000c
>=20
> Add a device link from the controller to usbmisc, so unbinding usbmisc
> unbinds the controller first.
>=20
> Fixes: e14db48dfcf3 ("usb: chipidea: imx: add runtime power management su=
pport")
>=20
> Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202082820.3764=
321-1-ragaprasanth@gmail.com?part=3D1
