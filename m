Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826765;
	b=MYOFwA3i08d5TN2TznBKQQa6UX+XcuiukCzn3REsR5vPDodYIW1gPLZx09lEcKugh0qR
	 LAf0wV2lX5eHlgSkIm24dEC1Dm8OaRmO37413PnPizVLpTQichuOtb6Q2YRapRs8Anlcz
	 FFoH9aQC5Yh7eBrwsidzXbXq7aaS9cvFin0IPzmmtzUFreYEYb+WLzjrKLbRwzpVy7z+O
	 nA93MAr0nwRyOc+MaCu8NMax8y9w1RClAfNn/LCU3l5s+qClL5r7VrJq+6ZOL38q9RbLf
	 q1BjXyn2waU5i0AF9+syA/IkJaCslmPFGREvITJUA7ZGMVYovtc0O5oXQTJuBCw6LFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y/FMpFQzjMbkTF84l+G1sxsTlzCk12Fwkju/xpPIsYc=;
	b=hYKeTSxufeCFCdM4XuHFg5A755SRSYW8UpIgFoHn1oJwo3hR6GbC279nCVIWH6X0dTap
	 hjzbgANnVSO8/nZ7dYnw3dHNcq+/kfy0AzTkg3UqOA1srpMTEln/8gfDgfa+4mtILf4dx
	 QF9KU8GugEHE4uOnUDwG9WyQ0UYt9INq2he7wkJTrCXEN+T4gwwTIPzrZwMIKFBZYyPPV
	 Ct4GuObGcrcl/wtfOrC0kfICJK+I05yIsiHvcP3dPuJjqAkR6++WBbG+9vg2PMOVxlKIs
	 uhBqyyWSJaG2VhiufM+5eEYY3/eO6Pi/kz9xdCBQjPCIkvglgarkb5kFmXkX7eJgRQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nj47pxWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A385606A689;
	Wed,  9 Dec 2026 14:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nj47pxWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9301F0092B;
	Wed,  9 Dec 2026 14:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826764;
	bh=y/FMpFQzjMbkTF84l+G1sxsTlzCk12Fwkju/xpPIsYc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nj47pxWStJqeBG9l84IhWzoXs2tgYNj20WvNLGqhg3PbMchllc1e3mYb/U70iOghx
	 c7sHw2HKmWR6XtTBZwvSG8e8yOlsirVEAkJulVYxnt+bBPfeQ73UffA/wdSOp3wAYr
	 ymy4aQOtkcSCkkhfohXVbVJDs4X81jzNJbnINy3G0ogR01goe7tUzRnxIUE/gGPNZa
	 zDRsGtLlpfv5rdZK5XFO2AiXJQaabVaAPxZumpOwUJzo+hm8HmPgPQSbvXa3vINx6k
	 52H0Njx8Qt3ev8M4H+Qk6wPaYABjbbsseKdIvaf9pfLI4CHOKsGg/+WP1UZEw19ps4
	 rAKUOvvSBv09A==
Message-ID: <sashiko-outbox-258922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/7] usb: dwc3: qcom: Assert controller reset on
 remove and probe failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209142152.3389756-6-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
 <20261209142152.3389756-6-faisal.hassan@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 14:32:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: dwc3: qcom: asserting USB BCR on exit blocks subsequent
  GDSC power-on
--

commit f730ea395b0bdb7c32ae9766e14b17f99a88d8fb
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

usb: dwc3: qcom: Assert controller reset on remove and probe failure

This commit adds reset_control_assert(qcom->resets) calls before
disabling clocks in the dwc3_qcom_probe() error path and in
dwc3_qcom_remove().

> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index f718460936abe..7ce007085e68a 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -876,6 +876,7 @@ static int dwc3_qcom_probe(struct platform_device *pd=
ev)
>  remove_core:
>  	dwc3_core_remove(&qcom->dwc);
>  clk_disable:
> +	reset_control_assert(qcom->resets);
>  	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
> =20
>  	return ret;
> @@ -890,6 +891,7 @@ static void dwc3_qcom_remove(struct platform_device *=
pdev)
>  		return;
> =20
>  	dwc3_core_remove(&qcom->dwc);
> +	reset_control_assert(qcom->resets);
>  	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
>  	dwc3_qcom_interconnect_exit(qcom);

[Severity: High]
Doesn't asserting qcom->resets here reintroduce the GDSC power-on
regression fixed by commit ef8abc0ba49c ("usb: dwc3: qcom: Don't leave
BCR asserted")?

If probe defers after enabling clocks (for example in
devm_of_phy_get_by_index() or dwc3_core_probe()) or the driver is
removed, the USB BCR stays asserted when device_unbind_cleanup()
detaches and powers off the USB GDSC.

On the next probe attempt or rebind, platform_probe() calls
dev_pm_domain_attach() -> gdsc_enable() -> gdsc_toggle_logic() before
dwc3_qcom_probe() runs to deassert the reset.  With the BCR asserted,
the GDSC times out stuck off with a WARN() and USB fails to probe.

Also, dwc3_qcom_probe() already pulses reset_control_assert() and
reset_control_deassert() before enabling clocks, so a later bind does
not start from leftover controller state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142152.3389=
756-1-faisal.hassan@oss.qualcomm.com?part=3D5
