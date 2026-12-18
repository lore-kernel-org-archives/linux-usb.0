Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628888;
	b=pvaD4tOKTClLduvYsEzsRsb6MDLlE8iLleKAt3Ug3oLjQtxP7Q52VPR6f4fExtrAafDf
	 o46ST7rK8ANLH5Ux+sTKaqNjTlmiLObti2EIS8uWplsFxmauo+5vwACD7asm8xxklJfAv
	 97aFXIE/zkh7CMJuzh+mONngiVoZ2wPWpPeywr4eMHt2M9azpPd7fbsp8o4chaUpoj2Ff
	 1YZb6R7hamVS273WQyXqnHeBzNmcUKSdVQSztcjQRvHEXhKdUBt9p1Oh4zARKL1j50r90
	 ELHB7joJgHjDVZkKubCcJhnA1yUp5sQy11Q9KzFmFuJxlvrj1hDpaxPJlQ+CB37pOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BlJKYB78o3CGvEvLYmZfopAHzInr/3CVqOZddcPcyZ4=;
	b=f8s93BdC4DPsSxVaH1Mjn8ZlJa0QyQUSLNfd7nfgqF8/Oewm1fn0Vo0M1N2M7zf3x38x
	 RBB9Zs4jQDH9Gl+7neYvYbZ6Bt1mNfqnf7Tqzo+fA5ksMF5re/sg+oI1zCAuQAi9sEe8q
	 43fuVbNCHfOvqv8fYkIQ9+0MIixRnTNmBHyJsNaVX3g+Z7Ie4HAQGCQjGZWM3gcE9BZ2k
	 FQD4YolvjlaDJOyH8ILBzMXmWncTl1/5fb0cR2ptfAxrqBUrEtszm9Z6CIT8klwJUS+fN
	 4hLO1qcR7ON81m8UWFJPM/Q7mlgYOleVAoQcQRBLoJdDEEDVsrV09qHpkCLDRpTCFtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwqz9guq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C7C606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 21:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwqz9guq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745CC1F000D9;
	Fri, 18 Dec 2026 21:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797628887;
	bh=BlJKYB78o3CGvEvLYmZfopAHzInr/3CVqOZddcPcyZ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mwqz9guqM/QFHfQcDtwEGrz5r/PS2YEyHCg7ZyPvXdGbTUO222Cm/F3N/PV8GV9I4
	 061ua0fNpNeXuTuj4fey4C8yuxvYr5u7oEIt6rFAWoi6RvVeXxgymIPXyvwDSD6QCV
	 oV780MPI1E5zT29XZR16B8qrgBwRw7f34HqZILvPdN3YXdGFw3WfgE+qBOTab+ru1M
	 8p7MQmxlWFevK5/sMgljaNgA3Z1u2tXE9024awUEQt8DKT2bfhLSovJ8Z0d4fhgUKx
	 CwzTFt4rQ9xdkxZpU6oJX4vUXbTu1Sa+khvREQzEicTzPD1gSGHPk4LQ74NhUrAEht
	 6WQfR3MBmpzmg==
Message-ID: <sashiko-outbox-278684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mt76 v2 2/3] wifi: mt76: mt792x: reset on vendor request
 -EPROTO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-b4-disp-a80ea67b-v2-2-1153167fdeba@proton.me>
References: <20261218-b4-disp-a80ea67b-v2-0-1153167fdeba@proton.me>
 <20261218-b4-disp-a80ea67b-v2-2-1153167fdeba@proton.me>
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
Date: Fri, 18 Dec 2026 21:21:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mt76: mt792xu_dma_init() falsely succeeds on hung bus after
  -EPROTO
--

commit 26af483a8921b736ca3603af70a35e1587ce39d2
Author: Bryam Vargas <hexlabsecurity@proton.me>

wifi: mt76: mt792x: reset on vendor request -EPROTO

This commit handles -EPROTO from USB vendor requests on mt792x-usb by
marking the bus hung and queueing a USB reset instead of marking the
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

[Severity: Medium]
Can this cause mt792xu_dma_init() to falsely succeed when a vendor request
fails with -EPROTO?

Previously, -EPROTO set MT76_REMOVED and register reads returned ~0, so
mt792xu_dma_rx_evt_ep4() timed out with -ETIMEDOUT.  Now ctrl_timeout()
installs mt792xu_bus_hung_ops, whose rr callback returns 0, making the
MT_WFDMA0_GLO_CFG_RX_DMA_BUSY =3D=3D 0 poll and mt792xu_dma_init() return 0.

When this happens during mt7925u_probe(), probe succeeds and queues
mt7925_init_work(), which breaks out of mt7925_init_hardware() on the hung
bus and hits WARN_ON(1) in wiphy_register() with no bands registered.

Checking atomic_read(&dev->mt76.bus_hung) in mt792xu_dma_init() or
mt792xu_dma_rx_evt_ep4() and returning -EIO would avoid reporting success
on a hung bus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-disp-a8=
0ea67b-v2-0-1153167fdeba@proton.me?part=3D2
