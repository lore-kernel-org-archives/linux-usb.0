Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527074;
	b=wXf/vs+6En7E7vwdJOOB2BV9guOWZvCLCRERdFQx01WzTusy1ga//yR0WoMgp5rP01An
	 hK+o6K5HRWIn5xfcM3OwvKCbsWE3wjnvif7uZ0LyzfbFIpWJu4XOw52yE0AOOgvz23jjw
	 iL26ABByfZRfqAOFWE7N0878VNfSGLvgKgvn4GDcCQgaCYrseclGhfWw8zGLYX47nIRfY
	 JcJuGLQoXd1DlD2KpN4/qwXcWi3J9mQteCKbyAtv/9bsiWZ1J8iF67AGyqrzmi03uiiNg
	 I+nsLlDgialZCx885Z/SUlsqU6MOc2pz/R/nj4gIdXT//S4e40/5K/67LXIDeURJ6Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UVA3qwj7vSku6gpII+3YJl1Bs/AU3eWyz/7FjZFqcwM=;
	b=NThnia3yrZsukkmdS0Kz4ilgZXdchI0D3usCqUxrKQTMWgvs+x3X2X4qN9p82eHF9ONE
	 6ZA4nBS2J4onR7NVFIhPEljPs83ZxeUCAGZdlG9ul5CuFSZk+9eZM9oR6HlTkVVFsgFEC
	 8XCUZc9XuXvwmCBwRhockJz8W8P7sW2bz4Zy0QGaB5sfw7kyHia5AgyRCsz1VfsiCfagi
	 xQi5agVUTzGkUkRrcv0FVmjvWT64lAA3ev+8g2E44s0C2kPrzfsOupTgyC0u2J0oc7AJw
	 sQvZje95H8892ENduHUPgECADDC6RIrs0zDEFMmz8Ri0zFQxvStqusGSS9BbOV6AUxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sNXVSRnI;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61492606A842
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 17:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61492606A842
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sNXVSRnI
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec11376809so560090f8f.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 09:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797527073; x=1798131873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UVA3qwj7vSku6gpII+3YJl1Bs/AU3eWyz/7FjZFqcwM=;
        b=sNXVSRnIM7DjYnwadnYNlyPbVH3fXk5mzPjMwM8Is+OCuZLTue5QjS52y+CKlzAOei
         Dd5ko4mQDGpXCjybW8FRiO0t7P/yWxjOWWBm3HhuoFWUZCMl/bmE+bDuYVm5EZ9WS9R2
         ZNYHimwXh+fi6Rrn47hY/8+bYrFXACELfRl9mfocw9vz2l2rsAfbTtMsC++PXtU92uCZ
         C+/REEn32480p+Hx2EWSpsIJVW97cVfkh5PjAqoh9+H+UOpGaSl2iV1zV2zlko0azA5P
         YIccKlXXmrzF8J9AQeik9iKvHDT6TjzELH31hjB6Ga2xvCU1atnBgSsk8N4rpvBrz4ll
         IfIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527073; x=1798131873;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVA3qwj7vSku6gpII+3YJl1Bs/AU3eWyz/7FjZFqcwM=;
        b=L437Hq3QYVeU2M0i8Axxg0DFXRbTgIZCQRQiVtVMVEtSjwB6hkfStTZ1gXhwWylxxK
         Eib349GVzJevn6pL2SMIOSdE0uuo1/UmV1slSsWLmGA2wSvBhGPj5p51xenzmaJbaZu9
         7bJ36XgcDM6VfRWNbbxOHeCyl8dkH05zqrT0lZYWBtCqY6aElpYfaZLvofjgI3SJaeHL
         uDk5vSvv0/w8cDaIDwPQYnCormuWDvo/bZlW0X/MXAIPza76MGzWBsRzo2+onDisTY4L
         7JvnJJRzixgWM7FjxHtrDKXIQH395IkwIG43+c68oguOCs+It7v6KoEgtH6vtbyjkX43
         xg7g==
X-Forwarded-Encrypted: i=1; AL+hErEEPzA1jej8He5CxXkxSOS2VsIAYlRjuFv3+8tRe0jkZjDARr3VNdzKsR37tluzpMcChzwMIgnAMsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbjd8S3GG3RNhmi2AimT0HqD0yVyYbLJl/V34mVGZrYOPywHL/
	s+8DVlU3IQ0PZcBiR7GgyrpoyjIZZXfSxj8zPjs/hPXyaMayzXFUJmANR+ZjfuEEddQ=
X-Gm-Gg: AZFdTZdUdW1zvzijsTKAUUAd+T+YMxJ/N7P3JsevcacZ9gR6qrgdFKSoHhglXAZxjpC
	fhUzTjVkAEy+GLI3w08QD2lgFqyUUT/mOQkHbbymdfHcN39tMPpt7Qs06VI49rVg+W/4SMm75wJ
	x/pmG0MO1uOV6QcZwuxKDdg5NoNGGV3484m4lAhtsv8SbTMGrpbcqmJ9Uyt2DJ1RGmVeKi1BPCp
	r5rkpgIRdrmhR7NfPnpEOEaixemFQ0+SijwpSRHbI+EKn4gh7Kp9qIu3nQ7Hh1M2XVvR2T/Pkyy
	uvMmPDDfxXp/igrDr6nCSTugcCyRY9FXmMmstrcetcLnuYfnymHGwgyWCgBD15xAgrITRMHSb4D
	3RXQxxABilhhw5cQvVJKIaP6bmSWW90lABfGchr0lyWjpaWIs5Ew3UJ/lDSK5NJHr/GdOszM7/b
	4j6uOf1kz9niVEzNyM1Aj3r1+/CnYGCbQYlvetH/f8lToxaDDML4qcFfYRuVu1unUlVYUHcLrr1
	yU4pWKd7bpIXRmFMH2MsbvO0gJYEzm+U85T1jv8LRi+iwZIOzJKoIIDn0FkdNb+njWnREOHZX2n
	JAV3Siv9FZGO+9dBcHmn1Vb5jxiVB8M6SrwIXfGYa/GLGiW/f/tZAMwYrzHIAaJx
X-Received: by 2002:a05:6000:611:b0:4bf:2f54:9818 with SMTP id ffacd0b85a97d-4ec1f1ab316mr4859035f8f.34.1797527072708;
        Thu, 17 Dec 2026 09:04:32 -0800 (PST)
Received: from [192.168.0.167] ([109.76.163.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm13935251f8f.24.2026.12.17.09.04.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:04:32 -0800 (PST)
Message-ID: <ddc2c343-78f1-4728-a847-51a14ec2334a@linaro.org>
Date: Thu, 17 Dec 2026 17:04:31 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 11:58, Vladislav Poplavskiy wrote:
> On a Xiaomi Pad 6, TCPM can wait for VBUS instead of powering a USB-C
> hub. Before CC debounce completes, the PM8150B can report zero in
> SNK_STATUS, which the driver interprets as default Rp.
> 
> CC_ATTACHED can also stay set on unplug. While debounce is incomplete,
> check the PMIC's attach state and report open only if it indicates a
> disconnect. Otherwise return -EBUSY so TCPM keeps its last CC reading.
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy<vladislav.poplavskiy2004@gmail.com>
> ---
> Changes since v1:
> - Check TYPEC_ATTACH_DETACH_STATE instead of always reporting open
>    when CC_ATTACHED is set and TYPEC_DEBOUNCE_DONE is clear.
> 
> I tried handling or-rid-detect-change. With no cable attached it
> fired about every 35 ms. Masking state machine changes stopped that,
> but TCPM got stuck in SNK_DEBOUNCED on both attempts with the hub.
> The PMIC reported debounce done with SNK_STATUS zero about 130 ms
> before the PMIC reported Rd on cc-state-change. I kept the existing
> IRQs.
> 
> I tested this with the Hard Reset and wakeup series on the Xiaomi
> Pad 6. The hub worked at boot and on three replugs covering both
> orientations. On all four unplugs, register 0x1509 read 0x01 and
> TCPM detached. After a sink-initiated Hard Reset, VBUS returned
> after 0.85 s and the tablet negotiated 9 V at 2 A. None of these
> tests took the new -EBUSY path.
> 
> v1:https://lore.kernel.org/r/20261217064531.71725-1- 
> vladislav.poplavskiy2004@gmail.com
> 
>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c |   13 +++++++++++++
>   1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index d433fc3e7e56..ea2376e68154 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -388,6 +388,19 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
>   	if (!attached)
>   		goto done;
>   
> +	if (!(misc & TYPEC_DEBOUNCE_DONE)) {
> +		/* CC_ATTACHED can still be set after unplug. */
> +		ret = regmap_read(pmic_typec_port->regmap,
> +				  pmic_typec_port->base + TYPEC_STATE_MACHINE_STATUS_REG,
> +				  &val);
> +		if (ret)
> +			return ret;
> +		if (val & TYPEC_ATTACH_DETACH_STATE)
> +			return -EBUSY;
> +
> +		goto done;
> +	}
> +

Why not move debouncing_cc to only flip false when TYPEC_DEBOUNCE_DONE 
is true in the ISR ?

We can then drop the software workqueue and just have the hardware event 
switch the value.

---
bod
