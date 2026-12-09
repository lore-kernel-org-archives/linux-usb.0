Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775184;
	b=0Xe40OgWm6KREOnXHw/fcvfm7hsAY0QsxFTabW8DLskvXSWuCtiLigefvaN8RugpD0r3
	 6M0Z8z3TpUnSxgTAUgnWJJyduDwO5cbvv/DK8ObBEoSmBrNWoq4A3eNAa3VfpHu4Hjf+c
	 V3H+oi2ZyyasrOsM6WPB5Wh1QhAWbQJS65tpiMQJrUykRZGsbZWJkzDmfvNHv+wjI8Xg0
	 0I6NVRpqWar5yu7ENmir0kJi5GVdGlMYPFtfLjGEgj7nPbJLZKtpzn61P9ScMIh6MDzEq
	 q/4v9+htwhUJhYLIcyroWvRawIWhOZ6GVRVwVjd5bum2tBgyQceMg/AlCFiDCILY4Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kxiW2SJdqM8inhpeQmaCrQulHoG6CIQEldURMMID+GU=;
	b=ZD3gosfCow4yQdanGLrennem7FKj9ECpWjom5r5kQk5Ah/h8GtYevR6vAYFceMmPxWR6
	 TZpFEZSG60gWUyqyopDOd8bjYLqQY8fw/B/ShSOoJbV8EvFEhI+2UHB5PIifRYypWXV+f
	 gI2AHm/n+drM6grm9mAy0nBE6rOWdWnb8fgFrZFeyV+h0Yr/FpEMd29JK4NxfymlXn+2I
	 qN5uXZzkPu56EzIWkqNYkLjAt4Nf2LQNO2Zru+xSXiAYO9PE2u5m3QUXx2DHHxYXRD2GW
	 jh9NVx2pzS5xO+OPhWaJw0pu/5TewRQtURChJtafKJWSIxfiH5hFhPz8elm3eGUL6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Boi0GpKe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31DB606A333
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 00:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Boi0GpKe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B7DD1F0092B;
	Wed,  9 Dec 2026 00:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796775184;
	bh=kxiW2SJdqM8inhpeQmaCrQulHoG6CIQEldURMMID+GU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Boi0GpKezfk+LE9zMx+Gift2Dxo1btXaxy8rL9cUvRCgUimsO+u9DKnRGJMAYkpLh
	 PKORMErOq6MTBhUaLJfc1Q426bV1vSLZaIBdvvvh+CfOBd5YTklZbvjtjo6f2pKzk5
	 9O07KP4yPUBo1xGj7U98DpRhGbutI50BYVdDjLHeODK7y5v/szCsFOoI7fIV5Px3qa
	 86eUtn10vuOxM2qBSrNA18rhLx9j63xdr0rlIfAZKzH7rqfvqhAFNEJGBJZ3msTO8d
	 sFbNHY5vP9kO04bFFUOY1mb31HnJUu2+v8m1U4wIBApjxEEyhKSrH3syPbpbvdJxqQ
	 56bJljcAi4H5g==
Message-ID: <sashiko-outbox-257704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdns3: restore fast OTG timings on power-lost
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongchao Wu" <yongchao.wu@autochips.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208235335.1563622-1-yongchao.wu@autochips.com>
References: <20261208235335.1563622-1-yongchao.wu@autochips.com>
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
Date: Wed, 09 Dec 2026 00:13:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: cdns3: cdns_resume() leaves simulate bit set on DRD
  enable failure
--

commit b7b27c2f631af929417e8727ed588ce787f309a2
Author: Yongchao Wu <yongchao.wu@autochips.com>

usb: cdns3: restore fast OTG timings on power-lost resume

This commit restores bit 0 of the OTG simulate register in cdns_resume() on
CDNS3 v0 and v1 controllers when power loss is detected.

> diff --git a/drivers/usb/cdns3/core.c b/drivers/usb/cdns3/core.c
> index 0c455a46a8f94..484b4a2b9c0d9 100644
> --- a/drivers/usb/cdns3/core.c
> +++ b/drivers/usb/cdns3/core.c
> @@ -512,6 +512,12 @@ int cdns_resume(struct cdns *cdns)
>  	int ret =3D 0;
> =20
>  	if (power_lost) {
> +		/* Restore OTG_CFG_FAST_SIMS, cleared by power loss */
> +		if (cdns->version =3D=3D CDNS3_CONTROLLER_V0)
> +			writel(1, &cdns->otg_v0_regs->simulate);
> +		else if (cdns->version =3D=3D CDNS3_CONTROLLER_V1)
> +			writel(1, &cdns->otg_v1_regs->simulate);
> +
>  		if (!cdns->role_sw) {
>  			real_role =3D cdns_hw_role_state_machine(cdns);
>  			if (real_role !=3D cdns->role) {

[Severity: Medium]
Should simulate bit 0 be cleared back to 0 if cdns_resume() returns early on
error?

If cdns_drd_host_on() or cdns_drd_gadget_on() returns -ETIMEDOUT,
cdns_resume() returns before roles[cdns->role]->resume() with simulate bit 0
still set.  Since cdns3_controller_resume() ignores the return value, later
resumes see cdns_power_is_lost() return false and skip power-loss recovery.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208235335.1563=
622-1-yongchao.wu@autochips.com?part=3D1
