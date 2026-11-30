Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043481;
	b=jFrccfiO8fqWCjmJb5iautVTWrbYNlZ/P1NqACOyZ9B5S4579MyBXI7ZwqIs6k7pzyOU
	 apVWVnIosZFfU/wutNo1mBILmim2ISEAIlCy1HTrLxwvsdZ5+32dEPDvCb1JChMJ/si+f
	 uLfJuCIZZECy/OIhk0MjWRDgypizRjIIThxyZDYHAOqBIMfuzVk1ICA+pByX4OG9mkkx7
	 4AX6ru4LqJc0PWh9KcieOGOsJCCX5QtaRkbqdSNjUAd7Z1x2pEgtph2tXGmDeZRicyHvC
	 juuIuxIo4EfzMTNP4UVkfl8miSdUIdZIE3lPHlJ1bADrwfshj55PrPJVTHeFECllsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rqob6+KgtfXwzlePLtlpSPsmJrsggF0mcIs7xw3L/64=;
	b=yeEkkXmOGkVMySAPMxU+YkQecNLkgsyHhCwoU6SnfxdjC0o22i4OyPZn2BP35J/JuG6e
	 2lZPW0kYDOtiQa3cntBnpJmpYe5F4ckm1Cc23frap4X5JuE2IXTpCJH/iNG2P5bVLxaYj
	 G55+iM/hPgix9WXa6WMCS4JtUChGa+qdGkhhEyU31iPNc78QLc1QuUKv2CkIv5aKpLI3C
	 l6R3BY65cHBajm25UHLelHc0uFfVpJmFLdzay0oXh35AFtYTKSta3B3s7OM3Y83zIDyTE
	 ZbhtXfQ3UvG0Rq5hhQRXYsn7CjqFFDcGOVrPO7xPEpXCRw0asCMaGHBnNnLyoRKdafA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="kz/X2QuF";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF26606A32A
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 12:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF26606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kz/X2QuF
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso93861385e9.3
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 04:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043479; x=1796648279; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rqob6+KgtfXwzlePLtlpSPsmJrsggF0mcIs7xw3L/64=;
        b=kz/X2QuFosNR9xo+2HG6rcHus1Ppp70eeeFCwFkMhApGHi6bWNOMdUgOLDkFxldygV
         G9LahwW3H5HhcmActGTdK8HHJIQ+wVx8SgfbOVLJwWDeHSu2rX9p8B7/ybAu8xkrb8+1
         5NCB0+Q9rPcpq+UK+wkxlOROtGMPizepEwBMEzTMYeMJcgpGTtlrgMm75smT+luKpcR3
         JeV+Jjgl2275n2jFQm+0z8KsUWmYFFviYN6vhyvhBGHM1LpHLbLGLonMZmZF4MiEJS+0
         MRR1aiMtp2ebcgKtIKiYaz1IYp68pcAEBsO4jpWWm/VcP4M2nPEompi/KwFez4bCC/RR
         yR+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043479; x=1796648279;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqob6+KgtfXwzlePLtlpSPsmJrsggF0mcIs7xw3L/64=;
        b=ORyLwRgkSijOKQaH1F4AM5Pm3irPITmMLr9DWxD6b8WUtwfCf/03jJCoJe6jao8W5H
         uTjqMcOXzQlL0hYfuLunOKHiqY+Lch66XbyoTiGQQ7YCnLKRU1nyw0D9ayZ2Z/40Xc4x
         Ib6TvCNCAmfDS9+jIWvEFsb9/fbO2+RDgVo0hcRvBwx9X99jC2PJ40Pvjqiy4uQilQ+e
         CzMEdcdnKhg4fY3K70IeMYPfPH3TwY8wEC9OldQ2Fh1vi5UihdARqz+y2HEm3nO+J1vu
         Ppi1bmK7+EvPsUi040ZuMPNgqeUWBnrLRCNiovyABJ77PQiQeH5jstLUacH2uegR92A5
         W4Eg==
X-Forwarded-Encrypted: i=1; AL+hErE5x7La13S28Q6t38beeXYpaZDRt9pYuIMWt1jTbGvkk4av4XVGqd9WWNkt/3llltrnnWLjyJhJcsY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VVdzNE6DsMk8J1M5LuLMWXrMBJg0ky7/LAFT/pmDThrhl+q7h
	jxuTadtErMMEbBugBZSlFc4EL6a4r///XL9qIULB32FGnRDsUh7S4JYi4qFxsA7SPn8=
X-Gm-Gg: AZFdTZcYY66wYf+LmkSLhhYY3+DH/+FBVNsjX/wBSZqLfjepDiHGY3b3NZ0ilpxMJ21
	6GGyq5NqbZlvJsvQ3ylWZQ5VKQjbrhnQqOasN5TSx1JjkVZ02ZYwsXZPhxc8LO0m9QIdxTvBBcg
	4fLu9xTmGh7BwCyba3JARX4jITOAFNekPjUTwQ1vE0hcTyjrZSVv4dlGRkr1NIkxosCIbG2BVGo
	Xz3RQ7yKMESr4OVgIpJghqL6nZLqJB24BXwIIgF83bF9KcW9Y5HNAZ80xY0TnRFpP5+n+QGpq83
	RPuRRrlnldpGW+zY91sCViRZSz0FMB9XsjDmNP52Dw77+cdCtmoszfUiPWiw2sCNKw498k6cqQj
	oCHY4LEGsJn5HWmlCSPPzQvKDczyez/2BEYoNg/46IfzHB+G9eq0hV8Ykv3ISrLHslX3gmfHDi4
	Qn8MNf235Kg0+zVEPGOV2IXdALemdpK8vj3AjT2Lqp4LwvtxdE3uDlVFbWCFDi64t+f8xNN7Aaq
	wTyg5Hxu8b1ROcm6gtsYLsiafFxhCaNH2H6rDBCsZ2NrEo4obYuLd1wkSW+3v4zUaOMOX60dAk8
	TpP4MLJ/hbPHsgJScdUzhpp53v5RFvbhyuLuVLPGS2jKAJbSvAEsmjUOeHxl8NU=
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bb88804d58mr766716155e9.9.1796043479048;
        Mon, 30 Nov 2026 04:57:59 -0800 (PST)
Received: from [192.168.0.167] ([109.78.87.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm633536115e9.0.2026.11.30.04.57.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:57:58 -0800 (PST)
Message-ID: <036dc7f1-51e6-44b9-996a-f458a1279723@linaro.org>
Date: Mon, 30 Nov 2026 12:57:57 +0000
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
Subject: Re: [PATCH v2 4/4] usb: typec: qcom-pmic-typec: detach the port on
 probe
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Guenter Roeck <linux@roeck-us.net>,
 Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org>
 <20261125-topic-tcpm-qcom-fixes-v2-4-6fede9a69f6f@linaro.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261125-topic-tcpm-qcom-fixes-v2-4-6fede9a69f6f@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 25/11/2026 11:04, Neil Armstrong wrote:
> The Type-C block may have been left attached by the bootloader, force a
> detach longer than tPDDebounce so the partner and TCPM start from a known
> state.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index f125ac722e8b..a33903fedfb7 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -803,6 +803,17 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
>   	tcpm->port_stop = qcom_pmic_typec_port_stop;
>   	tcpm->port_disable = qcom_pmic_typec_port_disable;
>   
> +	/*
> +	 * The Type-C block may have been left attached by the bootloader,
> +	 * force a detach longer than tPDDebounce so the partner and TCPM
> +	 * start from a known state.
> +	 */
> +	regmap_write(pmic_typec_port->regmap,
> +		     pmic_typec_port->base + TYPEC_MODE_CFG_REG,
> +		     TYPEC_DISABLE_CMD);
> +
> +	msleep(200);
> +
>   	return 0;
>   }
>   
> 

+Fixes:

Then

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
