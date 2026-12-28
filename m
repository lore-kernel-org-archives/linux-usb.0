Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466826;
	b=3TieLIo+rX2Pe4tkwZghVNIeGnZNPTVKw14ni079lxpAnZNMaw3Xm5Qh3nvKPLguChhz
	 PiuwL5fnBVMG+8alQnoKpd0hEkGDxs8uBDdO6/gGMEyUNuxPFudPTbSpQNa8kTMXD5uW/
	 GjTkZkJ3SOD52+pLsY4UDhqm73k88oBEzy3Cv2CPkut1VMyn6+ONOOeHZgMTK7j6YB0h/
	 luK94q8XXO3u5JfBZnvWfvlibuUW4iPnqlgo4rhelLI+TzTUVJCBq6YnWLsYO/F9RRH3L
	 es7l0UxTHq7Zh/kFPKianCFVC6ZAWvCbIMFt758fSpXtiYl1s/9ttqyWjoh0f54pCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0Fi2VX1dQzG75g337LxCDWG1UuUWHcxlEFdhvlFPTww=;
	b=L6NwjDxNiYRursFXDp0Tv8MDWD3Np3Xd6JvxdTFtkhzKdU7gAaWLB6DcD9vO6CEUnHPG
	 /HYRQgrBvOnUM667duKn14yIJj8bWsHKVvVlHQbmvX7oTdvMCqeRUzhHshce897CDRwgO
	 K/uMJ/UmHhuWabwSKJgtr3zcuzFKYGbSKYo06lDRKwFo0JYbS0cFnJzDVaI+vLmvkpStg
	 NpoLSrr/HKgg01QyQoZbhTNti+gxeZGhdQ9F/0WcG6DjclsrbHz1S7hh6YojdcgtfplCE
	 +qwCvqtH4hD5t5fyL52ZCScc2wVVELlylhvgjlZXYi+/wwWVPUIVy95SdNwFcinReDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKVEvdOv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3260E606A682;
	Mon, 28 Dec 2026 14:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKVEvdOv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C88321F000DA;
	Mon, 28 Dec 2026 14:07:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798466826;
	bh=0Fi2VX1dQzG75g337LxCDWG1UuUWHcxlEFdhvlFPTww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DKVEvdOvPU5yeYr9hJkGydk4eeSVuNH0CDqQsVDYARXR6ToANY9qnDIR6k28v1E3d
	 QZEyznifz+LKHDZmXRRgnc0M+nqDnQuVCIWOeP21wkFOYGjKQdLtnk6DeVHo4vJKgS
	 6TcAyQkyuEafHmk/kBgnyAy8mqZdRLUHBY+zK4/8eIygsH9wbLnD7sTib2cHhaC5id
	 AJNJQDG9PG6oUPRUk6suwuIC3G9INR6bZGL6Ma6ng5W0B1GgSqVW9h6UoZFsWPbVxZ
	 PuI8wT38us7ePu1bMp5nUythUK4rkcX3RSjhurRus/C+tNZnZRYT+zuoXB1jETefb2
	 MLyVOkuBPyN4Q==
Message-ID: <sashiko-outbox-290508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/6] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228135115.2721732-4-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-4-faisal.hassan@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 14:07:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: dwc3: qcom: dwc3_qcom_resume() fails to restore
  UTMI-as-PIPE clock mux
- [Medium] usb: dwc3: qcom: state_lost recovery breaks core reinit and
  PM state
--

commit c6473d361e00e3fb4793d48511f345ae7dac40c6
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

usb: dwc3: qcom: Recover controller state after power loss in system suspend

This patch adds a per-compatible power_lost_in_suspend flag to dwc3-qcom so
controllers that lose power during system suspend are reset on resume,
request a full core reinit, skip direct_complete in .prepare, and avoid
arming PHY wakeup interrupts.

> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index d17bdb218c97c..e310d6c9a3a46 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c

[ ... ]

> @@ -445,6 +461,28 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, =
pm_message_t msg)
>  	if (dwc3_qcom_is_host(qcom) && wakeup)
>  		dwc3_qcom_disable_interrupts(qcom);
> =20
> +	/*
> +	 * Only system suspend loses power; runtime suspend keeps it, so there
> +	 * is no state to recover on runtime resume. Go by the recorded loss
> +	 * rather than the message, so a failed system resume is recovered by
> +	 * the next resume, whichever kind it is.
> +	 */
> +	if (qcom->state_lost) {
> +		ret =3D reset_control_assert(qcom->resets);
> +		if (ret) {
> +			dev_err(qcom->dev, "failed to assert resets, err=3D%d\n", ret);
> +			return ret;
> +		}
> +
> +		usleep_range(10, 1000);
> +
> +		ret =3D reset_control_deassert(qcom->resets);
> +		if (ret) {
> +			dev_err(qcom->dev, "failed to deassert resets, err=3D%d\n", ret);
> +			return ret;
> +		}
> +	}
> +
>  	ret =3D clk_bulk_prepare_enable(qcom->num_clocks, qcom->clks);
>  	if (ret < 0)
>  		return ret;

[Severity: Medium]
Can runtime resume actually recover qcom->state_lost after a failed system
resume?

When dwc3_qcom_resume() fails in system resume, dwc3_qcom_pm_resume() retur=
ns
early without clearing qcom->pm_suspended or calling dwc3_pm_resume().  The
device stays RPM_ACTIVE with clocks off (and possibly in reset), so a later
runtime or system suspend can access unclocked DWC3 registers.

If dwc3_qcom_runtime_resume() later runs, it resets the controller and clea=
rs
qcom->state_lost, but dwc3_resume_common() skips dwc3_core_init_for_resume()
on PMSG_AUTO_RESUME in host and OTG modes.  It also leaves qcom->pm_suspend=
ed
set, so qcom_dwc3_resume_irq() ignores later wakeup interrupts.

> @@ -460,6 +498,7 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, p=
m_message_t msg)
>  				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
>  	}
> =20
> +	qcom->state_lost =3D false;
>  	qcom->is_suspended =3D false;
> =20
>  	return 0;

[Severity: High]
Does dwc3_qcom_resume() miss restoring QSCRATCH_GENERAL_CFG after the reset
on controllers with qcom,select-utmi-as-pipe-clk?

dwc3_qcom_probe() keeps ignore_pipe_clk in a local variable and only calls
dwc3_qcom_select_utmi_clk() at probe time.  Power loss and the reset wipe
PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW, leaving dwc3_core_init_for_resume=
()
waiting on a nonexistent PIPE clock on high-speed-only controllers.

Saving ignore_pipe_clk in struct dwc3_qcom and calling
dwc3_qcom_select_utmi_clk() after enabling clocks when qcom->state_lost is
set would restore the mux before dwc3_pm_resume().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228135115.2721=
732-1-faisal.hassan@oss.qualcomm.com?part=3D3
