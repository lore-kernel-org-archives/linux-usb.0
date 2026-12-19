Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662267;
	b=rKyedW2P9hy7Oaic9y6k5iV0jM4ze1J1BVP9houyxhZqpkrKgltwj3TqRlo10DOjsWCY
	 ue9rj/UUDCEAGdt/bbz9catrMeAq0yYti8KVygC1jZqgNPJY9vX6/XThm4G+c6TVSo/Mm
	 jm3s3jBrsQpChH8MGOGKqEl1wOMUvUxo5yJ1h+yg2mQ55pgpDM0r0XcdjD9+XUg2zQB1T
	 OKunySVfpdKoV1TlAKrSPAZNeohkLsVKxJQFS9g3XQNUvdfl0UcP110QHalS4Rq/XoSnU
	 QtFLDBe6sBNNhkeDvQ6tT3jau0oJDah68DHgwWWxAjN/0Repa+TfoKLDqnF0pA3+o/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cgukV41hzAfoGm/xUsjgKwmAaI8TbpO+nIapNBYtk+A=;
	b=oDwtblKVC3y82bZx/HDG/fniRQACgcSL80sqco61DU4rsa2P+J2ovVxv147mg8cNbD8n
	 03c7xUYeqAPrXN9hEOv2l+w7mVum+himUXleQKW1E//YKIjSx+TBFdZ0tPNx0OPoSwsu0
	 6pgOn9btCPSlYnmejL6YWxMOruEBMSGKCqIfVxAcSAdxLCeNsfUx/qbBIfGak/YlLsirP
	 s6dJyGIkYxb+DY/CgMURxs/Rnx8BVWdJpUz6MkoWOdDGSaCkyOy8lRAUVForqeuq+bdRc
	 sSJJITqvVzf2+vBm2hs2Gua8+u/02STvTZ6QB0oNQ1SEc5n+oZt1y/xfY7SLSJrD3dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOTTFQ77;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5435A606A32D
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOTTFQ77
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C069F1F000D9;
	Sat, 19 Dec 2026 06:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662267;
	bh=cgukV41hzAfoGm/xUsjgKwmAaI8TbpO+nIapNBYtk+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GOTTFQ77KkShqhSLSbrX8ts5aE5K5Z9oBo0QVbui58IPpbzEnB4DyZUu4gxj1Bkm2
	 /ZqtdcrPW55zZcww+ByoUeOo6bT23XIA55HTdEkvjMJWlUSFOjLk5cIy9SaweJK9nf
	 M1M+v+Fny4CP77RRAFliwhABqGyENffEuvNg8xQ8UjXp8HNOToOvbqf4YI2gGbeW26
	 VGg+jSDSRVcyiQQGEMtSmrDphdrdvdsOLkOajketqIhNsYSn4F8S5cnSgjlLcJe9EA
	 B15z9NzY5thnCVjXZS5yZ3y7383C3XpVyACJQ2hRs4IYXz+5EXqErsB+wWOTEy22Vk
	 yoBvNB1WPLVjg==
Message-ID: <sashiko-outbox-279120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] usb: dwc3: gadget: Serialize SUSPHY in exit against
 the soft connect
Reply-To: sashiko-reviews@lists.linux.dev
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261219062115.3928958-14-rdbabiera@google.com>
References: <20261219062115.3928958-9-rdbabiera@google.com>
 <20261219062115.3928958-14-rdbabiera@google.com>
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
Date: Sat, 19 Dec 2026 06:37:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc3: dwc3_host_exit() SUSPHY write races with
  xhci_reset()
--

commit 0cc1a78500f72e4cf4db147a7b7e3baae8acd5a9
Author: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

usb: dwc3: gadget: Serialize SUSPHY in exit against the soft connect

This commit takes dwc->connect_mutex around dwc3_enable_susphy(dwc, true)
in dwc3_gadget_exit() so SUSPHY is not enabled while a concurrent pullup is
in soft reset.

> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index 9164698fffd8a..c902e759ab5bf 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -5017,7 +5017,12 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
>  		return;
> =20
>  	cancel_work_sync(&dwc->err_recovery_work);
> +
> +	/* Don't set SUSPHY while a concurrent pullup is in soft reset */
> +	mutex_lock(&dwc->connect_mutex);
>  	dwc3_enable_susphy(dwc, true);
> +	mutex_unlock(&dwc->connect_mutex);
> +
>  	usb_del_gadget(dwc->gadget);
>  	dwc3_gadget_free_endpoints(dwc);
>  	usb_put_gadget(dwc->gadget);

[Severity: Medium]
Does dwc3_host_exit() in drivers/usb/dwc3/host.c have the same race against
xhci_reset()?

dwc3_host_exit() calls dwc3_enable_susphy(dwc, true) before
platform_device_unregister(dwc->xhci).  While dwc->xhci is still
registered, a concurrent child xHCI runtime resume can run xhci_reset(),
which invokes the glue soft-reset hooks without holding dwc->lock:

CPU0                              CPU1
dwc3_host_exit()                  xhci_resume()
                                    xhci_reset()
                                      xhci_reset_prepare()
                                        dwc3_soft_reset_prepare()
  dwc3_enable_susphy(dwc, true)
                                      writel(CMD_RESET, ...)
                                      xhci_reset_asserted()
                                        dwc3_soft_reset_asserted()
                                          <-- PHY access while suspended
  platform_device_unregister(...)

If dwc3_host_exit() enables SUSPHY between xhci_reset_prepare() and
xhci_reset_done(), the USB3 PHY suspends mid-reset before the glue hooks
finish accessing PHY registers, causing the same fabric timeout.

Calling dwc3_enable_susphy(dwc, true) after
platform_device_unregister(dwc->xhci) would avoid racing with xhci_reset().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219062115.3928=
958-9-rdbabiera@google.com?part=3D5
