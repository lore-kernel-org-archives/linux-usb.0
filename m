Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864965;
	b=dpfH/jYQoAopiG5bGHl2Zo6oCA8jNwZsZBl7jCJprgYrsq/zKoeQK25ibIPmf38LQbLK
	 JfWqLiH4KVCT3EoKRfPJKh7n0FS+FYbUVdHfzUzhMr94WERIz8KIdzsNvCd2DmhiVMfNJ
	 J1cO/xYORUaeXTr9PCKWZ0ou9KigDDr+iuvv/8G4LykTlodME0zH9kORUlWRCz089X13V
	 y2hj5tHdoZVz1QIkRAdcRz9TKyOtQrWBTL735FfZB/W+dDLvOEXDQl4s/TVHwgjTSjkPW
	 CSt4xrdrKs1E0kBbNsGhglrC7F/pEJ10JvC2fk+1PGH0txNy10bpa0DHWlrC9SfglRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nqLAwYW+iqvOOJDxn6sV9HovCLy/m79LxVJZB+vo4cc=;
	b=MosPfUnrEuf2pFVtJPKADnZhmav3grpRWe2MhTfFy2BVAKKldpOr4Ulf6g/dUN8k0ppu
	 3+Fs6WKhG/StEPWf3kJoKe6NWiEI2GhkQg/HsZ2Cz3ouibozt0WXdk7Q52Vc7idPzjd/a
	 j4qAezW0mAS2dQcjyFPTd1w8AEvXraw2KsMjXZ4u6t5D5885C5NJg6j482frSM6sAbp/r
	 FGSbaWywr67FCE+d28F504F7Dbgwyr9mLICMZ5q+UVWBkcgTllLKO3aN7zudxAvltHlcm
	 txS28tYDEZmQvFPiksMggsodReW16pp/IuajCS+Yl6UzH8iJzayiI826To97lGQZZKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYJUt24P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C23606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 14:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYJUt24P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682571F000D9;
	Mon, 21 Dec 2026 14:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864964;
	bh=nqLAwYW+iqvOOJDxn6sV9HovCLy/m79LxVJZB+vo4cc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FYJUt24P6oY/PipUa0eCCIt5G4mHeC+rY4QTAs3aKJtZtuX5y7gBoSY6YRI+tT3vl
	 nBcDOfwuIIRdAkepIyh5tJZgjPerTEMSHmpChgkux+RCBAZIj9F2QfJb8p7adJ0zRb
	 1p5fOFfNtpB7ER9t9MFfC/N17A53+aKRuL2Ie8Ngi6eFkDTF0RobtIsD2hY50uNBKR
	 g4uQEx/N2NP1jCjsf4uc2QpQSzK87ZMD76gJD2g3BlsgmFLugNyd2Se9cyxVLSx/pH
	 No7Ip0Ou28jZklLb/Y7ydriERhxw/ny78RX3pvib9TK89U9O3pZ7rs/nXeJbmnD+RM
	 /i1tSvATXZ84g==
Message-ID: <sashiko-outbox-281841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH usb v6 1/2] usb: typec: tcpm: exempt Soft Reset from the
 SOP' MessageID duplicate check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Hewei" <memoriaru@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_3F334309C50AD0E4F48D92DEBAD2D6FFB206@qq.com>
References: <tencent_210C2814C2409CD3CC4A40EB515BE8CBAF08@qq.com>
 <tencent_3F334309C50AD0E4F48D92DEBAD2D6FFB206@qq.com>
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
Date: Mon, 21 Dec 2026 14:56:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: tcpm: SOP' Soft Reset exemption precedes SOP'
  response fix
- [Low] usb: typec: tcpm: missing Fixes tag for SOP duplicate-check bug
--

commit 3bf688aad8b2bf5d2549af7b4a2957a207110715
Author: Zhang Hewei <memoriaru@foxmail.com>

> usb: typec: tcpm: exempt Soft Reset from the SOP' MessageID duplicate che=
ck
>
> USB PD 6.6.1.2: a Soft_Reset Message always carries MessageID zero, so
> the receiver shall not drop it as a retry of an already received
> Message. tcpm_pd_rx_handler() applies this to the SOP path only: the
> SOP' branch of the same switch has no such exemption, and a cable plug
> that sends a Soft Reset over SOP' while port->rx_msgid_prime is still
> zero from an earlier Message has the Soft Reset dropped as a
> duplicate. The plug never gets its Accept and the communication with
> it stalls.
>
> Add the exemption to the SOP' path, and gate it on both paths on a
> Control Message with a small helper: the Message Type value of
> PD_CTRL_SOFT_RESET (13) is also used by the Extended Message
> Country_Info and by a reserved Data Message type, and a retry of such
> a Message shall still be dropped. So far such retries passed the
> check on the SOP path and were handled a second time.
>
> Found by code inspection.
>
> Fixes: 6bd181ba60e1 ("usb: typec: tcpm: add control message support to so=
p'")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhang Hewei <memoriaru@foxmail.com>

[Severity: Low]
This patch also fixes the SOP duplicate check allowing retries of
non-Control Messages with Message Type 13 to be processed twice, which was
introduced by 5fec4b54d0bf ("staging: typec: tcpm: Drop duplicate PD
messages").  Should this also include:

  Fixes: 5fec4b54d0bf ("staging: typec: tcpm: Drop duplicate PD messages")

> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index d839695f6f349..3fec577d1212d 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c

[ ... ]

> @@ -4227,13 +4238,13 @@ static void tcpm_pd_rx_handler(struct kthread_wor=
k *work)
>  		 */
>  		switch (rx_sop_type) {
>  		case TCPC_TX_SOP_PRIME:
> -			if (msgid =3D=3D port->rx_msgid_prime)
> +			if (msgid =3D=3D port->rx_msgid_prime && !soft_reset)
>  				goto done;
>  			port->rx_msgid_prime =3D msgid;
>  			break;

[Severity: Medium]
Does unblocking SOP' Soft Reset here break the active SOP contract before
SOP' Soft Reset handling is fixed?

At this commit, an SOP' PD_CTRL_SOFT_RESET received while
port->rx_msgid_prime is 0 reaches tcpm_pd_ctrl_request(), which ignores
rx_sop_type and enters SOFT_RESET.  run_state_machine() then sends
PD_CTRL_ACCEPT over TCPC_TX_SOP and tears down the SOP partner contract.

This is fixed later in the series by commit "usb: typec: tcpm: fix SOP'
Soft Reset response", but this ordering leaves a bisect regression and
risks stable picking this patch without the response fix on <=3D v7.2
kernels.  Ordering the response fix before this patch would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_210C2814C24=
09CD3CC4A40EB515BE8CBAF08@qq.com?part=3D1
