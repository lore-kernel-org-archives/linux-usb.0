Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467130;
	b=M88QuEiwJgrXwimMpfUOYdrrO1H6ceM4UAZ+Ls2PlqfeSFV8h/vzG2fB60w6XVetq5GB
	 nSp6tr2DNxanfsxky3JeRZPHCRD3VnCmQOgPs9PSEy5Zkz3koWOAbQr2xY5RDxa2bSo0m
	 eYUnjyC4YxyzOGQbNnpPAKqxjAFNzlW3nVs4ysE2OrDYPb7eooiZ11YcOvDY1lS+vOqJZ
	 y15YicniHLexrUQWeevRfh2Dh6BU6iqHCufWCnaGHqvNWO2c8el5n2uQMDD0LqnE1TFiQ
	 ytY7gt69rEpd3clvP037gbFNX1TiNAp3Vd73ReSwmAwwZC5wNaxQ5t0uErpLH2W2cHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Up4BAQ3plHOTwKBHvLUMste8SAHHvR9Wq2fC9vvlDLc=;
	b=F3jKdfaQiJIAmZcBT1Pm+VdxOtR3z0XKahei7T+ipKe5eUVOJeicrZigHw+tpyNVHkQ3
	 f0kmiRSvNdhig32XUexhS5AdUld0J0GT1IydgsZU6awxJ4Wxr1XVgXtcvW5tuB5ui+1ZU
	 5YP5D2QCf4ENMjKjrT00HAjHPlxW9ThFf/2/V3VDtlza4h3jsRYvpOeTcEIF7jCER7+jv
	 9eSzB5kUuXF0G6SMIhr9E/azQnzkj1QYUCwX+y2t+h9KDpqAqMO4R3euYe1CaPH9Sl7p6
	 Hc2Crcx2MxVUxuCTOuTyZocZRK2HkopLDddPgKsDRh3AZxAfhilJjX8HcL8Jy7fWyWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c88XwxVR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3659E606A31F;
	Mon, 28 Dec 2026 14:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c88XwxVR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89A691F000D9;
	Mon, 28 Dec 2026 14:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467129;
	bh=Up4BAQ3plHOTwKBHvLUMste8SAHHvR9Wq2fC9vvlDLc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c88XwxVROZkVwyjP+j+dihfvST36coBnUaE/PTn4C8RdTe8qP1lvoil6rfM+91HZf
	 Iq6Ch0X9ZKtnuI0FJUQTnaVjSuWOB5iVDwhWFQ8NX5c5T8htpyXWN+yZ6hlgqIQj/0
	 zGCZiEdqDBoq+wr694Zctuv0XIySPQU4PV5UOPfTvSerN4PKOAfqleONVeIOTa8UoE
	 eGrr5VKyL2CSyCyE2DFndH1cmops43BAnjWc7vX1DSItrfb9PtZkRyD6ASfdi5q2QR
	 sizZfI6Fcp1bwh0rP5phWhN1vY+tqn/J1lVWI6Dlj+8appjp+JS37uJh/p4AChBulW
	 bLwQVKnqD/4Yg==
Message-ID: <sashiko-outbox-290513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/6] usb: dwc3: qcom: Keep wakeup IRQ enable/disable
 balanced on failed resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228135115.2721732-2-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-2-faisal.hassan@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 14:12:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: dwc3: qcom: dwc3_qcom_suspend() overwrites usb2_speed
  when armed
- [Low] usb: dwc3: qcom: missing Fixes trailer for commit a4333c3a6ba9
--

commit 322287a38f0eb7badffe38cd52500672848fcf51
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

> usb: dwc3: qcom: Keep wakeup IRQ enable/disable balanced on failed resume
>
> dwc3_qcom_resume() disables the wakeup interrupts before enabling the
> clocks. If clk_bulk_prepare_enable() fails, it returns with them
> disabled. The next suspend returns early on is_suspended without
> re-enabling them, and the next resume disables them again, so every
> failed resume leaves the disable depth one level deeper and host-mode
> wakeup is lost for good.
>
> Re-enabling them on the error path is not safe either: the
> level-triggered ss_phy interrupt can stay asserted, and the handler
> can't make progress while the controller is not resumed, so it would
> fire continuously.
>
> Track whether the wakeup interrupts are armed and make enabling and
> disabling them idempotent. A failed resume now leaves them disarmed and
> balanced. They stay disarmed until a later resume succeeds, after which
> the next suspend arms them again.
>
> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
> Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

[Severity: Low]
This fixes a bug in the original wakeup interrupt handling in
dwc3_qcom_resume().  Should this include:

  Fixes: a4333c3a6ba9 ("usb: dwc3: Add Qualcomm DWC3 glue driver")

> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index d9f7bfcdc0cd3..d17bdb218c97c 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c

[ ... ]

>  static void dwc3_qcom_enable_interrupts(struct dwc3_qcom *qcom)
>  {
>  	int i;
> =20
> +	if (qcom->wakeup_irqs_armed)
> +		return;
> +
>  	for (i =3D 0; i < qcom->num_ports; i++)
>  		dwc3_qcom_enable_port_interrupts(qcom, i);
> +
> +	qcom->wakeup_irqs_armed =3D true;
>  }

[Severity: Medium]
Can this leave port->usb2_speed out of sync with the armed DP/DM wakeup
IRQs?

dwc3_qcom_suspend() overwrites ports[i].usb2_speed before calling
dwc3_qcom_enable_interrupts().  If a resume during __dwc3_set_mode()
skipped disarming IRQs because dwc->xhci was cleared, a later host suspend
with a different USB2 speed updates usb2_speed while returning early here.

On the next host resume, dwc3_qcom_disable_port_interrupts() branches on
the new usb2_speed and calls disable_irq_wake() and disable_irq_nosync()
on a DP/DM IRQ that was never enabled, triggering an unbalanced wake
disable warning in irq_set_irq_wake() while leaking the old DP/DM IRQ.

Moving the dwc3_qcom_read_usb2_speed() loop into
dwc3_qcom_enable_interrupts() after the wakeup_irqs_armed check would keep
port->usb2_speed consistent with the armed IRQ set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228135115.2721=
732-1-faisal.hassan@oss.qualcomm.com?part=3D1
