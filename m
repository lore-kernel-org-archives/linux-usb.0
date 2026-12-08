Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769689;
	b=ynFD3F9/COvAH5iUE3fBUuYIAUjefOPCqJ7SIDe4IUKU8B9L09JnQzruCKOVVPimNxDB
	 GB7ThNmRPfJeu8yGPGVb0fQx0eUvpYGBHfNCSrkr40iK5DHx7Nf21trcbKw+VWni84O14
	 01CY7ElddLsQ619cg99uQ0uNfzExZBYu5wtCg8WSxJi0mYLF6FaRKaRWrh2zK9fmb3+pw
	 rF6jicbiNCVINo//HmjHh883tE94d4YjJhxWO1nk/byF1RpUAPBFrNtjbZtMpD3hk3I7W
	 rZJpax+2ykVv5hDQ81eUvGJGCl3W9uOsdsntkf+PciO+fw/f9/joWebL4qDKwzVjNHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=28bE5vbr+/rxlX17Rn7+XkS9z9T8gd73Z6MUApxWZNU=;
	b=03YX3dMphF57BZ2bAHaBLGy2y1n32I179eR/T850vLG5yd4X2t0elHH0EwB6LEVBwjvW
	 P+IFqwrViaRml28gJ/e8DI0WQMANLwUwG8f+q7a37aLM4xClv3gAKuA0PrcB0RJeHgI4x
	 jMMD7NVl9s1mEZyRM1iunh+mAI07b+RrP/5gdkeHMQMQl0ztirzRKww2hf2aYWFxtRcB4
	 cxSuBY/pKd816mLi5yvq3BUiPr45L32QtX9XEBr/QD0A1Qc3ZHfkrqx96yYlVirumZmnJ
	 CCRG41OIMWMMgokV2YHFlhsCH354DYaDxq+4e4xYNeoyxRvgLfWNiL2Gs+8z2So4MAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4GXINDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B778606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 22:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4GXINDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFD8C1F0092B;
	Tue,  8 Dec 2026 22:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769689;
	bh=28bE5vbr+/rxlX17Rn7+XkS9z9T8gd73Z6MUApxWZNU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R4GXINDwuRCV2dbeBLuHGn/8MHSgrYUzL40zYzgNp3SKXM6VW5TSOTxK3lP1Sp4sI
	 tJzOPpVfAZ9uOsD533CBUAfR8NUakvDGT+Oej+E3teYgOh/5+0VZGebHo7nXVohWUk
	 FG7z+g+1ItnK7a7RrrZtPTqyFSnaDA8jaka5C2u+YuuoTCcdDemjf5YDLkvP1QIiIz
	 d1ATTCirveXgBJo/2PTDIfzxl4TQeM+sAaetich6pFX8oh6E8S5HCJTROfwNzjRkD+
	 Bu1CRoqxy1RfRKYwKOakE+X1l/ob/t0u6Vk769YcyNv6YzT4AMm+18cH7mfx1cVspZ
	 2qpus3sFZ3dSg==
Message-ID: <sashiko-outbox-257628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: dwc2: gadget: honor pullup requests in
 core_connect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Inochi Amaoto" <inochiama@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208222955.23724-1-inochiama@gmail.com>
References: <20261208222955.23724-1-inochiama@gmail.com>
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
Date: Tue, 08 Dec 2026 22:41:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc2: unlocked enabled/op_state race in
  dwc2_hsotg_core_connect()
--

commit 53d5fc4e151570f8183efb2f5de8ae34ae7de0be
Author: Inochi Amaoto <inochiama@gmail.com>

usb: dwc2: gadget: honor pullup requests in core_connect

This commit adds a check for hsotg->enabled in dwc2_hsotg_core_connect() so
that DCTL_SFTDISCON is not cleared until a gadget driver has requested a
pullup.

> diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
> index 7ef704568e090..7209c1cbaed25 100644
> --- a/drivers/usb/dwc2/gadget.c
> +++ b/drivers/usb/dwc2/gadget.c
> @@ -3679,7 +3679,8 @@ void dwc2_hsotg_core_disconnect(struct dwc2_hsotg *=
hsotg)
>  void dwc2_hsotg_core_connect(struct dwc2_hsotg *hsotg)
>  {
>  	/* remove the soft-disconnect and let's go */
> -	if (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD))
> +	if (hsotg->enabled &&
> +	    (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD)))
>  		dwc2_clear_bit(hsotg, DCTL, DCTL_SFTDISCON);
>  }

[Severity: Medium]
Can this new hsotg->enabled check race with dwc2_hsotg_pullup() and leave
the gadget stuck disconnected?

Unlike other callers, dwc2_conn_id_status_change() updates hsotg->op_state
and calls dwc2_hsotg_core_connect() without hsotg->lock.  Meanwhile,
dwc2_hsotg_pullup() checks hsotg->op_state and writes hsotg->enabled before
acquiring hsotg->lock:

CPU0 (dwc2_hsotg_pullup)          CPU1 (dwc2_conn_id_status_change)
hsotg->op_state !=3D OTG_STATE_B_PERIPHERAL
                                  hsotg->op_state =3D OTG_STATE_B_PERIPHERAL
                                  spin_lock_irqsave(&hsotg->lock, ...)
                                  dwc2_hsotg_core_init_disconnected(...)
                                  spin_unlock_irqrestore(&hsotg->lock, ...)
                                  dwc2_hsotg_core_connect(hsotg)
                                    hsotg->enabled =3D=3D 0  <-- skips conn=
ect
hsotg->enabled =3D 1
return 0

After this interleaving, hsotg->enabled is 1 and hsotg->op_state is
OTG_STATE_B_PERIPHERAL, but DCTL_SFTDISCON remains set so the gadget never
enumerates.

Because dwc2_conn_id_status_change() calls dwc2_hsotg_core_connect()
unlocked, it can also observe hsotg->enabled =3D=3D 1 and clear DCTL_SFTDIS=
CON
after a concurrent dwc2_hsotg_pullup(gadget, 0) disconnects, reconnecting a
disabled gadget and racing on the read-modify-write of DCTL.

In addition, hsotg->enabled shares an unsigned int bitfield word in struct
dwc2_hsotg with connected and remote_wakeup_allowed, which are updated under
hsotg->lock, so the unlocked write to hsotg->enabled in dwc2_hsotg_pullup()
can tear concurrent updates to those fields.

Acquiring hsotg->lock in dwc2_hsotg_pullup() before checking hsotg->op_state
and keeping hsotg->lock held in dwc2_conn_id_status_change() across the
hsotg->op_state update, dwc2_enable_acg(), and dwc2_hsotg_core_connect()
would serialize these transitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208222955.2372=
4-1-inochiama@gmail.com?part=3D1
