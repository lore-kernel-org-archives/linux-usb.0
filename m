Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360822;
	b=Rsv2gIHEpMEky4Z/zXnvLTQ2IxdfUze5LMuwzTEN0TdOa8Hje6g7i/6w2pfKEjvXwSZp
	 0Wf/lo8gWyWMD5zbu9rj4t+AMSmUE1TeHUEzxyUhkCfjKcYaOypiUbLdqsldM2ND7OP4/
	 AsNQwUi/j5Z0xYmi/wPX6nxW3tnMPw6z+0GLaPgOoDR2YlcEaI2I9Ssq+M+wHDXyO2wT2
	 KQJ2RkRm0tXYqKavJbhvLvOcAxwHsle8G3PKhydTTWiGHaT06owmSgIPfYKoDAveALEYN
	 XDFER2M5cbZYeMnSbotwkBAojwpEzKCaz6J7MzGBD5E4OqyXspg/UC7i6rj4SWZq+Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kYWkRMwrPhSQbTy+e1z6flI6XEUEPiE8LXkv5TgpRrs=;
	b=4oGQudpu9LynDDweJjAlUySRX3asPKK57T2mRSrkSZyN1pzXI0FzzSsresmQewRjm1NO
	 ZMFmKB9/RCRq1jnvyHGhXeEC4hupFQ1M+rEljjOzdGTqlnaxNIBN5b0Qy7D2utpJtN5Mr
	 SM0QUBm6cETHcSqzngrySbpMzOluAi/PBJxk69Mr0g1Pv7Fwt4fX1q9bWxvWF7RoPw5zs
	 +EYetRGdGIKzlyz5RIh2rkInu0/3oOSmXdmd4JjDtQCKEkyYaDtOApvdUpkKar7ZJ6pK6
	 9p3iafofwfSYvMUV5lFsU3RJzkH8sE7VDY/pueSZvW/VcmFtqI5pRgw8N4d0n49Hksw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8byZ9kb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BE1606A31D;
	Tue, 15 Dec 2026 18:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8byZ9kb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22671F00936;
	Tue, 15 Dec 2026 18:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360822;
	bh=kYWkRMwrPhSQbTy+e1z6flI6XEUEPiE8LXkv5TgpRrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m8byZ9kbCh8Y+SnFQEWNJfp0etBzyLT8iaupHmLa1nTYZlnfudcirmKAoyDMlF8WM
	 0miseBe+H4VH3q+Zkqz28oc1qzLZQ8/9g8hdWnWvH6bezGJHWUfkpAi7wabz66w+1D
	 lVioxejfAJdy96fmGoXgD6l4biClmNoNzfQA21Th1/+Drp/6zgmGsJfbXpv0uKZAcy
	 icQ88x7APvsHY/IqH4R7+MS4q2PstmaV4DxORfD6hnXcGhVKLrGvn0NAZMtfqQDNT9
	 YRKhsqtTdB9ILialgqPJrykdbcsJFozdQnnQ+jQbrUEXyx0N/S/S4IsrC4QTpjWJSF
	 3miuRcjfSqPZw==
Message-ID: <sashiko-outbox-271280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] usb: chipidea: host: calibrate the PHY after
 starting the host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-4-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
 <20261215-msm8974-hsic-chipidea-v2-4-0e15b4f3ce6c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 18:53:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: chipidea: host: missing phy_calibrate() on
  suspend/resume and bus resume
- [Medium] usb: chipidea: host: ignored phy_calibrate() return value in
  host_start()
- [Low] usb: chipidea: commit message inaccurately claims dwc3 calls
  phy_calibrate()
--

commit 62b0824060f64accbee5bfedf5efb8bc56d527bc
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: chipidea: host: calibrate the PHY after starting the host

This commit calls phy_calibrate() on ci->phy in host_start() after
usb_add_hcd() succeeds so PHYs that require post-init programming after the
host controller is running can perform it.

> ... The generic PHY framework
> provides phy_calibrate() for exactly this kind of post-init fixup and
> dwc3 already calls it; the chipidea host does not, leaving no place
> for such PHY work.

[Severity: Low]
Is the reference to dwc3 calling phy_calibrate() still accurate?

Commit a0a465569b45 ("usb: dwc3: remove generic PHY calibrate() calls")
removed direct phy_calibrate() calls from dwc3 and moved generic host PHY
calibration into USB HCD core via usb_phy_roothub_calibrate().

ChipIdea bypasses that path because host_start() sets
hcd->skip_phy_initialization =3D 1 when ci->phy or ci->usb_phy is present,
leaving hcd->phy_roothub NULL.

> diff --git a/drivers/usb/chipidea/host.c b/drivers/usb/chipidea/host.c
> index 3862aebccb231..6b75f90709ebc 100644
> --- a/drivers/usb/chipidea/host.c
> +++ b/drivers/usb/chipidea/host.c

[ ... ]

> @@ -192,6 +193,8 @@ static int host_start(struct ci_hdrc *ci)
>  			(ci->platdata->flags & CI_HDRC_IMX_IS_HSIC))
>  			ci->platdata->notify_event
>  				(ci, CI_HDRC_IMX_HSIC_ACTIVE_EVENT);
> +
> +		phy_calibrate(ci->phy);
>  	}
> =20
>  	return ret;

[Severity: Medium]
Does ci->phy also need to be recalibrated on system resume and root-hub
bus resume?

Because host_start() sets hcd->skip_phy_initialization =3D 1,
hcd->phy_roothub stays NULL and hcd_bus_resume()'s call to
usb_phy_roothub_calibrate() is a no-op.

On system resume with power loss, ci_resume() tears down and re-initializes
the PHY via ci_usb_phy_exit() and ci_usb_phy_init(), then calls
ci_hdrc_host_resume() -> ehci_resume() without re-running host_start() or
phy_calibrate().  ci_ehci_hc_driver also does not override bus_resume.

Any PHY relying on phy_calibrate() will lose its calibrated state across
suspend/resume, leaving attached devices undetected until a full host
restart.  Calling phy_calibrate(ci->phy) in ci_hdrc_host_resume() and a
bus_resume override would match what HCD core does for managed PHYs.

[Severity: Medium]
Should host_start() check the return value of phy_calibrate(ci->phy)?

If phy->ops->calibrate() fails (for example, a ULPI viewport timeout in
ci_ulpi_write()), host_start() logs nothing, returns 0, and leaves the HCD
registered and early VBUS enabled against an uncalibrated PHY.

Checking the error and unwinding usb_add_hcd() via usb_remove_hcd() and the
existing cleanup path would match usb_add_hcd()'s handling of
usb_phy_roothub_calibrate().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-hs=
ic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com?part=3D4
