Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661795;
	b=ZTFw08JKDfC7f7EgdfD6bGoOGi2srmFIpQO9Ht2Qp9tU7JJccPDgl2BuHxcKEWQYKeoE
	 dVwfsU45C9ze+GJ110BOCclubCn6YiX94Gdkyg55DW45Js9014B2zrqWuSPCoM5iJY9Pk
	 ChR0ai4KjTLQISVknW+RCOHxIjYlr4G5y0458B+n8cH9o2CUQwBgKQAvbnEmRr2Isl90N
	 Ow8KO98/Yy3gF2+xTSr2H4AfF18kl/JSpPL8w1bPFcBEy9bExEEv2c0r4sDInDIY9ivOG
	 M80m++nqCwijIFxgrrdTZ6J4ae3poW3UegiHBw92qMg2ktZHXiEM51QcjR7mN6YdT7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YnOpMWk4Hxr1qJkpfHSfFUaaNrkArSufvnUQiPxdHnY=;
	b=SMvLjtDMtIJn0pMafxuD4Z8bb9hqUF+Z6Yh6QrFnhQ51hJzJBaoe1wvxhq+ZirsWHTx9
	 MXP1SRQ3Hgj38gmsqZKfLvqobNwLUMVj3y7hyHr2bI+/EpejvIB3+POqA3R2ibyC1GJ+E
	 YTT/quy1XMd9VztiqALOrwEwA7ZqPkvAFHUGU2eDFHHQvX48Z6uiYgkM2VQARf5xkGhOL
	 QMXWzmvG3NndskxGo4FZYONhqPiuTDp2m1Zzd5EZtct40aVXObgw4TdAT3On4K8GXcqsa
	 +FNMgYDLjHQFoaF+fg7batswNEffiYa+Tt7JkB1DA+QG5kFkXzECTYjSkmNDJAODnjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDtW+J8k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31553606A681
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDtW+J8k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BAA71F000D9;
	Sat, 19 Dec 2026 06:29:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661794;
	bh=YnOpMWk4Hxr1qJkpfHSfFUaaNrkArSufvnUQiPxdHnY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CDtW+J8klQR3GCuxX+zjd7dRb+GMFcbbHbrxtI8VazI9Ym6VBICejV3ceSSdOHQwe
	 hj3E4AfGRUQWVwMYTxzUR00o+z4RAPpdG07D4oFtZ1AqeNwVph2T+ti/4hgWApsFyv
	 /xBnaTzHRoUiuF4O9mwSlXcj1OAOTp62FD8qldT2nOeOBezYioIj79++idwVNDx1ca
	 A9PdxWnW13BICIf7p2UoGX87VhG+brDMKyreeKCudH6iaWUAPGieLRy79NXB/OCiE1
	 y7wsJaPrrsD5GVY79TVgzgIu+3KUIN8Rs/zhOzuUnCbF0Pv+RrtFtMAssCe6pB0Xv9
	 AHl8LU6doG7eA==
Message-ID: <sashiko-outbox-279105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] usb: dwc3: Split out and export
 dwc3_enable_usb3_susphy()
Reply-To: sashiko-reviews@lists.linux.dev
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261219062115.3928958-13-rdbabiera@google.com>
References: <20261219062115.3928958-9-rdbabiera@google.com>
 <20261219062115.3928958-13-rdbabiera@google.com>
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
Date: Sat, 19 Dec 2026 06:29:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: dwc3_enable_usb3_susphy() placed in
  skip_core_init_mode section
--

commit 2112123eddbab967c2cacb149f63757cbfa574da
Author: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

usb: dwc3: Split out and export dwc3_enable_usb3_susphy()

This commit splits USB3 PHY suspend handling out of dwc3_enable_susphy() in=
to
a new exported helper, dwc3_enable_usb3_susphy(), and declares it in
drivers/usb/dwc3/glue.h.

> diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
> index a3c8d339f0505..73c60525e74cd 100644
> --- a/drivers/usb/dwc3/glue.h
> +++ b/drivers/usb/dwc3/glue.h
> @@ -163,6 +163,16 @@ void dwc3_gadget_exit(struct dwc3 *dwc);
>   */
>  void dwc3_enable_susphy(struct dwc3 *dwc, bool enable);
> =20
> +/**
> + * dwc3_enable_usb3_susphy - Control SUSPHY for all USB3 ports
> + * @dwc: Pointer to DWC3 controller context
> + * @enable: True to enable SUSPHY, false to disable
> + *
> + * Enables or disables the USB3 PHY SUSPEND for all available ports.
> + * It takes dwc->lock internally.
> + */
> +void dwc3_enable_usb3_susphy(struct dwc3 *dwc, bool enable);

[Severity: Low]
Should dwc3_enable_usb3_susphy() be declared above the "All of the following
functions must only be used with skip_core_init_mode" comment in
drivers/usb/dwc3/glue.h?

Unlike dwc3_enable_susphy() and the other declarations in that section, its
kernel-doc has no skip_core_init_mode restriction, and it is meant for
general glue drivers that do not set skip_core_init_mode.  Placing it under
that banner contradicts the header's documented API contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219062115.3928=
958-9-rdbabiera@google.com?part=3D4
