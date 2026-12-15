Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349870;
	b=fGfTGaAo9a9QAPEg8Scdk4svt4lwpBI8Hic8oQyx29PLRZJIgzs7Y1vb8hJ4Mq0Y14RW
	 YYPohDvQL+ImZnMwRdhmCtB8Q8aiM81L2MG1dy9WZxKOg8Pbgs/eUFbREfts8p9RIhdx1
	 bOVsF6CFWhuPO/wk3o0Ep5ZSiEdTcekspPR9525yoBTxsWk1jbKcy/wrP2jTVsvYhqsNO
	 vZIZ2mC86/J8LHaKo+Es1H4J4ezm3vWkdVL40wh1dSDScmz5aG4lghb4YtT4SI0eDF2Vl
	 4UXKy1kRDHL1XTZjsfuN5ahXbj+hTwVLzJQ7uk4sQRYF5p0tl5Hbhu8EgUnwj74oqow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hRiiN9ZD3OMXPzWzrB2XytROJX3OGsh+DAaOQVnJlOk=;
	b=JBZL56jRZiQCWY9B3ZWKxcawRzaikOI3QpxivSH5ua66vpOBxlw7Y+pROmN7d0Nik5bO
	 R2dkj8Y3+K3XONx6baI6AdVYTMsumpKVpSHUvsg/nuFzLO1tdg/LttuxC9R2XyaA+ZIk7
	 BQFOxjdWjdYc9BuRftpUoPI7RMw5xiudxm0/WAV53Yso1c9zcGXE9GL8Ig/w4Qa1m1c8P
	 dw4ONrHfRZ4iOeZOU3FdTnudbXsRPTh28vdMVjY4R8v92wA03LfM88m8+7fn+P8hqf4AF
	 6lBKuQ1Xz3qTFZ84brZ3G+3ZLOXWpdml2zV4iLRGNj0VjGFfb8ZB941RxQQbulniv7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tECl3TIv;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5992A606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5992A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tECl3TIv
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso696243f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349869; x=1797954669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hRiiN9ZD3OMXPzWzrB2XytROJX3OGsh+DAaOQVnJlOk=;
        b=tECl3TIv/yD8JsNhbHOkdd8LjyLHCrrKm7oRMGLPMAoxAldUxL+OyeiCTsCucX+wH4
         k70gops0QvA9+OckfgesWAv8aNfUe5VL4qK3mJLJV28fsp6PPk+mKSLkXLNyDeCAjjwD
         A+m9wDSbqZzBTfNTxu3M77KuqO2I7T+LJNEItCkkSRf45cplQa0/X9dk4laKOSX01LuK
         ieyz0p1oms/HcKE5KdM1Yb9FV+M7NwFdByIg5Ck8azJ8w69ygvptsK65x9b4WodPVtFd
         nhYDs2a8oFvL8/lIzEki5W3TknpgF6bk90dycHQoDjdUe95Crs+6afCd3HmdroIhIt09
         /eJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349869; x=1797954669;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hRiiN9ZD3OMXPzWzrB2XytROJX3OGsh+DAaOQVnJlOk=;
        b=AUg77VmeiqjsOyIxKR86VEYR/BY/HNAF0Rb9hhC1YpJQxlLEbACLXH3lJfd4af/6V3
         E+yK2agfjBcfgZ8+E5IAsLMVFycTANyeRFLYBiiqfUOHdQ1sRuPZQu47wivWTpnnrC+H
         eiEtoos29Qe0wpa0TKnXfFDtFoV9XwshDDvjcyy9QxZU38fsBfn3QLICc1bPlk1d49qj
         NsZtbbe3FJTXK8Kkfnktm1QEhpuxAStC+CGvr0X/H63v18DgwSwLazNOacfKDpkzHcVM
         aHWd//s/TQZUwIfwHkYKj1fSlzrwN6/ehjAFI28nMst1xDlL3J/mzLEiKj6oAZPJCSCT
         0uQA==
X-Forwarded-Encrypted: i=1; AL+hErENuwWcAUY5XlYzMj/MUJE7n2rh9VHCRHAvoAB/P2sLt3ToS39jR2OxWUwcT8S3BgxEmfZ696PRk3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uExqLiulL7FXDV8OQ5MjdKjZK0fm49zfeDAYu/XmUWtm/7SMJCA
	RC161hyyQKeKaXI1XnduwD+AdGANYssG9wbiV/r4b+4VvDpDaNwEjMU1g96RukCi0nklr6p/ttT
	vqrX+cxM=
X-Gm-Gg: AZFdTZfLEiyG0OW83MLdEZGN6iqcvpQkGXPGfXHzKKxpv2tb8yf3FyYMVL/OdHHdcWP
	mu83+HOD3b39bfOvUmH8pxHA1VqQV7yWE69/xwUwwEGwwgS97SAb2aWr8EreWe0jF9h2+e9Fhch
	XFnEMm1humUSf2IdPTvZrY3xTRw6JvwLJC/uWneQteLsQs8ZbBn86HukkjfOfnIuB2zg9OzOgxG
	z79URiNTMV+A1cZTP0F0o/uUYPDVrGAFJSTltrKJhrlrLDIh+Rsih/flv+S4JyTUy9XjV2m3nPm
	jZ5B9SMl79R2SH54T83hTTawkSVaycJ27mQYLREhFVVv49gkeIv27iiie8AlppbnYvXeH33npHq
	b1XGd5W5L6Js6E/fldfvL25UHJlqW6jA7Otx9+fCm2bPaGgP8FwWkHrHIPzO09XeGiucY0KI0js
	oloxZRE3Asqtdhjshhn/jl1LwNC1Nng3ocaZ2knIhXbILTaBZcq750wEHDBIjediSnEdH65HtuR
	u2AMLT4S93O/O55KW7mXTAwOuICu/C39Mp1obkjv+rdiFx69z48yXNb1hLsah8zcyL+eAlqqE5u
	jp0KBl3AfxVJnQoFzaS4W6tO5wY4keGi67fZkcJ+hqXVWmhGew==
X-Received: by 2002:a05:6000:25c3:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4e55b358fd7mr16256626f8f.34.1797349868191;
        Tue, 15 Dec 2026 07:51:08 -0800 (PST)
Received: from [192.168.0.167] ([109.77.132.124])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc6ccesm4531068f8f.38.2026.12.15.07.51.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:51:07 -0800 (PST)
Message-ID: <63c69b15-e373-492e-9b16-3d43982b229a@linaro.org>
Date: Tue, 15 Dec 2026 15:51:06 +0000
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
Subject: Re: [PATCH v3 1/4] usb: typec: qcom-pmic-typec: keep the sink
 attached across a Hard Reset
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
 <9c52174b169215a8db0b2fd4ac822e543b808814.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <9c52174b169215a8db0b2fd4ac822e543b808814.1797346316.git.vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 15:09, Vladislav Poplavskiy wrote:
> A source answers a Hard Reset by taking VBUS down to vSafe0V and back
> while staying attached. The Type-C block leaves the attached sink state

"leaves the attached sink state" is vague - also which Type-C block, 
this piece of code here ? In which case say qcom_pmic_typec_port leaves 
the attached sink state "active ?" "as it is ?"

Reading this sentence I don't know if the commit log is referring to the 
driver or the the TCPM subsystem or something in the TCPM subsystem 
representing the type-c port ? type-c block ?

> when VBUS goes away, so TCPM sees CC open in SNK_HARD_RESET_WAIT_VBUS,
> moves to SNK_UNATTACHED and starts over with a cleared Hard Reset
> counter. With a source that ignores the sink's messages after the reset
> this never ends: VBUS cycles every 1.5 seconds.
> 
> Set EXIT_SNK_BASED_ON_CC, so the block leaves the sink state on a CC
> detach only. The downstream driver sets it for the duration of a Hard
> Reset. TCPM tracks VBUS itself through the vbus-change interrupt and
> already handles VBUS loss in the other sink states, and an unplug still
> opens CC first.

This is a total LLMism - please give a clear description. I've had to 
read this over a few times to make sense of it i.e. read the code and 
then go back to the commit log to try to figure out what the commit log 
was saying, which is the inversion of what a commit log is supposed to 
do i.e. provide a driveby context which helps a poor dumb reviewer, review.

> Seen on a Xiaomi Pad 6 (PM8150B) with an Apple 30W USB-C adapter, once
> Hard Reset is actually sent as such.
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---
>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index d433fc3e7..97eb45259 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -670,8 +670,14 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
>   	if (ret)
>   		goto done;
>   
> -	/* Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms */
> -	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC;
> +	/*
> +	 * Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms.
> +	 * Leave the attached sink state on CC detach only: a source drops
> +	 * VBUS to vSafe0V during a Hard Reset without detaching, and TCPM
> +	 * tracks VBUS through the vbus-change interrupt.
> +	 */

OK please don't let the LLM write this for you.

State a thing, state another thing, state another thing, then state 
another thing. A bunch of concatonated statements which are probably 
true but add more noise than signal.

"EXIT_SNK_BASED_ON_CC to flag xyz"

> +	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC |
> +	       EXIT_SNK_BASED_ON_CC;
>   	ret = regmap_update_bits(pmic_typec_port->regmap,
>   				 pmic_typec_port->base + TYPEC_EXIT_STATE_CFG_REG,
>   				 mask, mask);

---
bod
