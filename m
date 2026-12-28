Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452457;
	b=kahdlX7ybzweUcXXS8cyWgsbZYIj182SJXbENrZhkEHAoR2qMFM8kdeMro+GvJoNRAuK
	 ntja+s9/lWf7ugEMp84bv5VQk3T/fFFO2e5R7bFCo22w+lxWV2LqZAD3klj740edK61rW
	 jiQWTX3n7ocbCk/SxAm29m4zqWw9oGtsuvoMtDpeyzdOzDZ/OiHuSI5rcNf4PJbLIKYM3
	 MhYV2ZbGDcbPXH678fzJ4x5ELOtXJWsZ9NBHcIYfPmbABJBD4ehgIIqXJPd4rIGtfWT6S
	 5aFJtIsDvXm8H65q3o9Q4jTgi73QhmZKQPe/geKWnh18OjvAp4iL14h0RI9OWHG5WeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vvf8QFIrcPG+z0RnD4IX/NvgD6Hl/GBwTS46PY5LH5M=;
	b=ktdE0CQtew3Le8T8bT1ZFu82EJMnVbby6TFikRuyvbWK12bJ9/hi7QsnTds0dcRXRSze
	 O6HH2PxaNZBKFiKvpocGjwP07RQ//1z3v2JiT8psge0L5U3Tpi52T2Fvb8V0yQ8GDnIKS
	 ZdOCQuiXhPzuuk7ycxMnTAVbXxzYuz5uLMBlaDzMrL5uJ9fh2fPxpHduoM2EIME3AXFVx
	 1UKaSKOx+ip+fJSsSn2Nf4BxJLHeU0F4PlgOzOGBCv2x0gnthQ+9Clw4s2L/UaQHPVpH+
	 OpAgmi348nZqLnfu80xKj3Eztgq3AxPjh1n5yc+1RHDQsyv0TJl9bhlxfhIzQYQflkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huRK8HWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA02606A31F;
	Mon, 28 Dec 2026 10:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huRK8HWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D221F000DA;
	Mon, 28 Dec 2026 10:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798452456;
	bh=Vvf8QFIrcPG+z0RnD4IX/NvgD6Hl/GBwTS46PY5LH5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=huRK8HWCPwv69fnoNZXW/OgF0OD0maeAyfmkxjSCglSJbbwP+t6C1qV3/TA8wtHvd
	 AEE7ujnPkeM6FPV5DNfJE87e7PnDs5spIA0uxD0+bFyNNMAnoAx+71ZqymCS/55zJ/
	 Bv5WsjEEox7QhVy4aLUiG+SKUWS4aKvi8eYQ1ptzpxZb0Nigft23Kt89dscsu1qll7
	 /OerJ4bgTmYoJPxQnGtFAvoh6tAkD2ahqNRi6jOsvuCeCsqOsNqIVE09aUEvH2ZO+i
	 +NBtRAoFS7Yedc4L2IVMgq7ulUWeDknhVDNHylP556wvdBzOlLRQDobOZfKt1yUamU
	 UcDcS4UIxdRMA==
Message-ID: <sashiko-outbox-290200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: shikra: mark Type-C port as
 wakeup source
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rakesh Kota" <rakesh.kota@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-3-620b971aa401@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
 <20261228-add_wakeup_support_pmic_typec-v1-3-620b971aa401@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 10:07:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: qcom-pmic-typec: missing wakeup teardown on probe
  fail or remove
- [Low] arm64: dts: qcom: out-of-order pm4125_typec node in Shikra EVK
  DTS
--

commit 3b70b428419a229cee681ac69cf0cdc210de90cc
Author: Rakesh Kota <rakesh.kota@oss.qualcomm.com>

arm64: dts: qcom: shikra: mark Type-C port as wakeup source

This commit adds the wakeup-source property to the pm4125_typec node in
the Shikra CQM and CQS EVK device trees so Type-C events can wake the
system from suspend.

> diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boo=
t/dts/qcom/shikra-cqm-evk.dts
> index bde3b7d81acec..600df7014a74d 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> @@ -56,6 +56,10 @@ &remoteproc_mpss {
>  	status =3D "okay";
>  };
> =20
> +&pm4125_typec {
> +	wakeup-source;
> +};
> +
>  &sdhc_1 {
>  	vmmc-supply =3D <&pm4125_l20>;
>  	vqmmc-supply =3D <&pm4125_l14>;

[Severity: Medium]
Does enabling wakeup-source here leak a struct wakeup_source if
qcom_pmic_typec_probe() fails or the driver is unbound?

In commit "usb: typec: qcom-pmic-typec: support waking system from USB
events", qcom_pmic_typec_port_probe() calls device_init_wakeup() with no
teardown in qcom_pmic_typec_probe() error paths or
qcom_pmic_typec_remove().

Because device_unbind_cleanup() does not disable wakeup, the
wakeup_source and power/wakeup* sysfs attributes remain on the unbound
device.  Using devm_device_init_wakeup() or calling
device_init_wakeup(dev, false) on error and remove would clean this up.

[Severity: Low]
Should &pm4125_typec be placed between &pm4125_ss_in and &remoteproc_cdsp
instead?

Both shikra-cqm-evk.dts and shikra-cqs-evk.dts sort &label overrides
alphabetically per Documentation/devicetree/bindings/dts-coding-style.rst,
so placing &pm4125_typec between &remoteproc_mpss and &sdhc_1 is out of
order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-add_wakeup=
_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com?part=3D3
