Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587412;
	b=RDBFC+g+H2ps9vDKDCuNMzqnblZxV4F8lqm6aE2tER4Mk/WikudrtVgeSJjJCvtssR+r
	 v4XvS6yIoVw+Gl3H0f0/S18AXAUGsXUi7GchkJb/74sXWxylLVDVrpnhuRUk+sibEDIj1
	 s5dbQGx+iEDRaz6qGeope7sTqJTsDsEVWETpbgFuWNDp8q/8tmFPhkT5ZF2DqsO7guO/e
	 bcQS5igins0wi+1L8R5JCHzGlFQQkRoUvqQPYxH+jeez0bfs4XrXq7aLCKdIcaQfthrh/
	 /OfDfAUF4AaTU1I8gJ02mdq/qWlSMaDzXIk0AHf3kSu7MmoAKRPkGC11pCQGMbfgcgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sDWMeE6ebB1bYtSXfx5uwmCEDn53fjNuysTIYJ2BsBU=;
	b=Mzhh1K2UwH9SlC9Xx7PyvH3aMFXFRb/lKWzLsBiQEN5+muO4T+HxQ+7JrIYhH41x7bvh
	 PxHVoWClWCiov3bmUyMYrJ99P+T1wnR2KU5fKPobBlKZVZT/A6lPRqoZVtZ72OcwMwxau
	 J4LheeYGbidozWIUhtjneHd4Bw3krNcZSzHxNb7mUQDBBQTFwsCcKZpusGNHnSRWHao/Y
	 3S3uFJ4a2r5oZoMLc49KtLsb1XsqXahJzCGe1DLc3X2qE37gYrqmA+NQlC+6HgLogKu+V
	 OEj/1VN1QADLtWIqpI/vkxSEcjZDUO5UDvl2O/Sp3b2Dm6C5KO/Qbaw7cVpm1PfUbxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtDxRxzs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D85606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtDxRxzs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802321F000D9;
	Fri, 18 Dec 2026 09:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587412;
	bh=sDWMeE6ebB1bYtSXfx5uwmCEDn53fjNuysTIYJ2BsBU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BtDxRxzsZ5J14993yCAAHAptx6j+tGpBJhYvuuL0aIt+WNXbdpt3pyAb5GyLwr4UW
	 N8QLWX3nlX0JQKqI+7FZLMG5JwEZyYpSZavBcD7JL7Kd54OO8UFzBW7oyR3wz/L1aT
	 n5UlN0eBd4Ac1GGTQRbUidbGcA21utVBGHZCwRVDh5lEXI6ok0lLVRtd4M9+PLICSv
	 u/aPKqy2MFFu5EFypwyNkMGmEoRZ+vcXGARmMZnYALO2LlNBey77Pl7mRpToaEPzO5
	 kNunaL6Zbyb4YpjkE6ltseba7f9p8LrFLQTMk4F6OzD5VKv1LT0V9zI8TCvNnw4fEF
	 WNY1hwqkJ8GTg==
Message-ID: <sashiko-outbox-277232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mt76 2/3] wifi: mt76: mt792x: mark the bus hung after
 -EPROTO on a vendor request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-b4-disp-1d164c1d-v1-2-3e4a4e9c9e3a@proton.me>
References: <20261218-b4-disp-1d164c1d-v1-0-3e4a4e9c9e3a@proton.me>
 <20261218-b4-disp-1d164c1d-v1-2-3e4a4e9c9e3a@proton.me>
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
Date: Fri, 18 Dec 2026 09:50:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mt76: mt792xu_dma_init() falsely succeeds on hung bus after
  -EPROTO
--

commit 33fc6c2c058a4b0f38124330251b11e2a4be9f8f
Author: Bryam Vargas <hexlabsecurity@proton.me>

wifi: mt76: mt792x: mark the bus hung after -EPROTO on a vendor request

This commit changes __mt76u_vendor_request() so that mt792x-usb devices
treat -EPROTO as a hung bus and queue a USB reset instead of marking the
device removed.

> diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wirel=
ess/mediatek/mt76/usb.c
> index 6e0c783f59c48..402fb28b43cce 100644
> --- a/drivers/net/wireless/mediatek/mt76/usb.c
> +++ b/drivers/net/wireless/mediatek/mt76/usb.c
> @@ -36,6 +36,19 @@ int __mt76u_vendor_request(struct mt76_dev *dev, u8 re=
q, u8 req_type,
> =20
>  		ret =3D usb_control_msg(udev, pipe, req, req_type, val,
>  				      offset, buf, len, MT_VEND_REQ_TOUT_MS);
> +		if (ret =3D=3D -EPROTO && dev->usb.ctrl_eproto &&
> +		    dev->usb.ctrl_timeout) {
> +			/* The device may still be attached. Stop the register
> +			 * access and let the driver reset it, as after a
> +			 * timeout.
> +			 */
> +			atomic_set(&dev->bus_hung, true);
> +			dev_info(dev->dev,
> +				 "vendor request req:%02x off:%04x: %d, marking bus hung\n",
> +				 req, offset, ret);
> +			dev->usb.ctrl_timeout(dev, ret);
> +			return ret;
> +		}
>  		if (ret =3D=3D -ENODEV || ret =3D=3D -EPROTO) {
>  			if (!test_and_set_bit(MT76_REMOVED, &dev->phy.state) &&
>  			    ret =3D=3D -EPROTO)

[Severity: Medium]
Can this cause mt792xu_dma_init() to falsely succeed during probe after an
-EPROTO error?

Previously, -EPROTO set MT76_REMOVED and register reads kept returning ~0,
so mt792xu_dma_rx_evt_ep4() timed out polling MT_WFDMA0_GLO_CFG_RX_DMA_BUSY
for 0 and failed probe.  Now mt792xu_ctrl_timeout() switches to
mt792xu_bus_hung_ops, whose .rr callback returns 0.

Because neither mt792xu_dma_rx_evt_ep4() nor mt792xu_dma_init() checks
dev->mt76.bus_hung, the poll succeeds immediately and mt7921u_probe() or
mt7925u_probe() returns 0 on a hung or unplugged device, leaving
usb_reset_work armed and queuing init_work with unconfigured DMA.

Checking atomic_read(&dev->mt76.bus_hung) in mt792xu_dma_init() and
returning -EIO would preserve the probe failure path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-disp-1d=
164c1d-v1-0-3e4a4e9c9e3a@proton.me?part=3D2
