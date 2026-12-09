Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827508;
	b=mVzsLKKHQAZ7voDB95ywINOiKbgb845i568r8gI54i5JpcArXmd2YCy6INYP6v2DDxYJ
	 kUmVKWyihe15LJSqURvmA22XmlfIUU1aitlllabaUnur6C+VglLIHyIYqZrnQRIpRnV/e
	 zhJHkwMJaDg/6SgvCSnWdOecc9a3AuK14BKo+ymBxhwbjDbwKbPYQNLkUFpFKbPOmb0gk
	 grVvY4Xq7kPx946kyfSlbiwVx0zlzakEFWQYPyhrxONT2QI7VTzqmlF/ut1v+M8CA9rO+
	 X3h0ylVr8gYNQN3morcIHrAV7u5ybZyCFqWn0YqqJqxNMAvbh48XbPRCHZdrqzsuYWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sB4Kz4zsSiKqVzdzoEFJo80rWwGJnwiv1QyTPO+1e2Y=;
	b=YvX9DKlw4xTCdwqU/M3aLGBiLQX+RaL6zoZFud+UpDY1HxJ4YPbR/WaqGbrsT2uj4/xB
	 Kpdym0epW1I3ZHnI8ZEg6PUaDqzVnIPSALeZdEfeubNgXWNEBXloizvsVojhHu5py6fPd
	 7swYGZCCYZH2vv+/Wc2IPK6leBvJc/lPRLAQRc/frK+HrXe7r276gWlGeE4ztG75gL+yC
	 U57N4R7u2HQ/nhgBqZhAnw0K5ioDVLVtRS6QLcxS/+1bEymTfJQdwpRqWijKBJN/5fu5+
	 5DUptin+n5uDU4QGGphxk/XOebxhwvW/yRVnQvSp5nM7moLZzoDPFmgk6DFbsG6b2eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJSgpmtl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F24606A31D;
	Wed,  9 Dec 2026 14:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJSgpmtl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02691F00936;
	Wed,  9 Dec 2026 14:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827508;
	bh=sB4Kz4zsSiKqVzdzoEFJo80rWwGJnwiv1QyTPO+1e2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AJSgpmtlkSL5Da7fxvW2ABMunRuAnbxQMqHSjZX95x21R1U9HqWHLs+l/NtQoeuz/
	 FZCirBsXjRD+P4/2jju59B8/o9hsCyyzhvFmkE7erOPhUqGobeIzDeI3nFHGfjOSEb
	 cd3+VkWRLVUsD6lLQJtnGsbWHIkIrcofa1XPeCZ/9e4eE9PNInWXtgJRIOQoG6qwLE
	 WgVemdD7dZFPR/rLZHM6VUU9UXlCThfneK59nqVXjQcnWyEO2r6YTYNqTZX5FxSg4g
	 J/WK6apdq5b0Cb5DMmlSK59C4WgTJXKwAEzLib3LMzJaMspuKTRV3uqAvBRSLWMUd3
	 zG8cSb8vLY4FA==
Message-ID: <sashiko-outbox-258955@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/7] usb: dwc3: qcom: Restore VBUS override after
 system resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209142152.3389756-5-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
 <20261209142152.3389756-5-faisal.hassan@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 14:45:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc3: qcom: controller reset precedes IRQ disarm in
  dwc3_qcom_resume()
--

commit 102838969ea43fe88f22813e16ceb6f8d73ebacb
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

usb: dwc3: qcom: Restore VBUS override after system resume

This commit re-enables the Qscratch VBUS valid override in
dwc3_qcom_resume() after a system resume that lost power when the
controller is not in host mode.

> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index bc2549923ec5e..f718460936abe 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -487,6 +487,14 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, =
pm_message_t msg)
>  				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
>  	}
> =20
> +	/*
> +	 * The reset above returned Qscratch to its power-on defaults, so
> +	 * restore the VBUS valid override set up for device mode.
> +	 */
> +	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg) &&
> +	    !dwc3_qcom_is_host(qcom))
> +		dwc3_qcom_vbus_override_enable(qcom, true);
> +
>  	qcom->is_suspended =3D false;
> =20
>  	return 0;

[Severity: Medium]
Can an error in reset_control_assert() or reset_control_deassert() earlier
in dwc3_qcom_resume() leave the host wakeup interrupts armed?

In commit "usb: dwc3: qcom: Recover controller state after power loss in
system suspend", the reset pulse runs before the wakeup interrupts are
disarmed:

drivers/usb/dwc3/dwc3-qcom.c:dwc3_qcom_resume() {
    ...
	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg)) {
		ret =3D reset_control_assert(qcom->resets);
		if (ret) {
			dev_err(qcom->dev, "failed to assert resets, err=3D%d\n", ret);
			return ret;
		}
		...
		ret =3D reset_control_deassert(qcom->resets);
		if (ret) {
			dev_err(qcom->dev, "failed to deassert resets, err=3D%d\n", ret);
			return ret;
		}
	}
    ...
	if (dwc3_qcom_is_host(qcom) && wakeup)
		dwc3_qcom_disable_interrupts(qcom);
    ...
}

On a power_lost_in_suspend platform in host mode with wakeup enabled, an
early return from either reset call leaves wakeup_irqs_armed and
pm_suspended true.

While pm_suspended is set, qcom_dwc3_resume_irq() returns IRQ_HANDLED
without clearing the source, so an asserted level-triggered ss_phy_irq
will cause an interrupt storm, the failure mode commit "usb: dwc3: qcom:
Keep wakeup IRQ enable/disable balanced on failed resume" aimed to avoid.

Pulsing the controller reset while wakeup interrupts are still enabled
also risks spurious wakeup interrupts during the reset pulse.  Disarming
the wakeup interrupts before the reset block avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142152.3389=
756-1-faisal.hassan@oss.qualcomm.com?part=3D4
