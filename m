Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795874047;
	b=IaQ9k8CjRVf0f1UYrrQMm5R5z9rF42zef31eqnD/7uWYMoPkrXi9h2n+Z/9b57qApher
	 DLWgGCwWe31Uxglo+/atesn+440LH/BIMmTlFfvI/LqkDAwNEYt1usLlYDwX4wTsHr8XR
	 yb2lsIkcX+fTGKI5HZqRf4ryaDQoN9kVXN0ZbrnTP6ApfvZXbN0F2n6ihKFySJImEk5cR
	 gvSfI/aE3vO4J/zjJCPkTvq0UzpbopVOeyPOStSONyDJAd12lYz66eOev95muCHXB7xfn
	 8BEmpFs1rWhuzww6uyagutLVCR/w0Km134/SxJxOhocF+glhwn/hBrTQq5N/0hn8hRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795874047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9mX1XwkpZzZFlEfmqdehYAaIQV9Aq1Y+dGqXT/HOfNg=;
	b=lLXUHBNnDKo0UmHidn9ngFsEOLve0sHaNlN4P3K0gM7b6kMadRb66UXIXiqiaR+XRhpi
	 JUBELiNJP9FFowo8YIyPijDs55wY/V/8xosxySmf1Nj6UiNtMkHtx8j28tB83SGVBbn5G
	 2oRlRiKQc05ts85bT5+wJdRO/k4+uKhWAh8nbA9bJiLZFUy0V28v93cT9oxKuzIIjgoND
	 r7B3Gf63U3mccYNpgL4Kxrqz2/KACM1MdRH/gzH/151PsSYee6u6umx7jNGDi0h9nI+2T
	 0h+TWaK1pI20DLZdU/Pp3/VCALtyPVPNOAyqZkMft27q6j4Of8IUJdpDv86ze0h6kfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qi2hXA7x;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C18606A31C
	for <linux-usb@vger.kernel.org>; Sat, 28 Nov 2026 13:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C18606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qi2hXA7x
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c14a204305so6017977e87.3
        for <linux-usb@vger.kernel.org>; Sat, 28 Nov 2026 05:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795874045; x=1796478845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mX1XwkpZzZFlEfmqdehYAaIQV9Aq1Y+dGqXT/HOfNg=;
        b=qi2hXA7x7wrRxNS2ksI35vF6o18iVAI3siMasQCM0/EIvffM/SgAi9ZV87TC+rfFl+
         H5C/YM1XB9Qut/evinyE8MGbSoyucEesjeEw1HI7Ta739KwyxudLpTEblh6MIA3s+WR5
         +M7pCyTPFnJvc1NOGc6orBtpamkbWmSz03k4L26GfbeDECZPji8MhwOt8zFRsURVKAls
         5cLsXHTN4w4d3Pp/ShBy/VwZIzTV+kfNVMNj17HuUUMXbgKdKYPb+Gh4sqTWys+zQDN3
         u8+76dz5XMoumQKDrnAt5S1X3nDr0XG9tn5EtHgTikDZ8poG9RP7jcRfkfIablVyqSj7
         1P5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795874045; x=1796478845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mX1XwkpZzZFlEfmqdehYAaIQV9Aq1Y+dGqXT/HOfNg=;
        b=Ruj01pz8L9Qt2HP1kO0nxJibfuARVP06jtdKKrHggBzOGXQZe6JPotgpaSEsNffsyY
         lkK9Uu0MaFJVS/qq9IYkltVGMvH9IwmUlfTyxhyFlnxZUCNkXfYP4Oth+bj6tge0NKgj
         clYZzElUKH3SQn6wS9aFk6I2UrJkR16xSS88ClNG7k0nJekgDWR+7S/KkEH68JxIPy1i
         eTvEV4XRbSFz4Me/SYnRoyoyvuIlRJlWmtg1z14Lqx96Khcp0mfTyFGlEc0yrgjUHBAB
         6vHA34u2nVyd0B01Th2R00SwTIOldnDslhRl5w82SCYbVWTnV619RMKVdK/CnLjoq3Bn
         jSxw==
X-Forwarded-Encrypted: i=1; AL+hErFKZlBYCY7k4RkE4eK5khppqGmPttYQ5wa/s1BdK0xnXlI0ZOYawMWx2V6tovGIghkziGKo1iUn7i0=@vger.kernel.org
X-Gm-Message-State: APuU4Z//jRZh2REuQGx4Z5FXg6TFPVU4DRdqAUS7fitpJgA1np2aImAK
	v1IJezpwod7obemkhKW+GymbXJYEVydqCSUxvdKDsLdzpILKrkLBGs5g
X-Gm-Gg: AZFdTZeRhOL+Jpl3w8tenjXq/4pYF7ss7Z6Sk6jiNm5WQQoOwrqX5Jf4rtjSC+GzXUP
	4wYP6I8vntkQXYBHPXwYfRyJT6iTToDU9ecrD/5UzN0dSHznt5VbuvPKMSdo/5zKSHMB6dDtZec
	m7gfHigtv7JAyl6UN2S7C9E/LQQ9AoeS+/QrcJPkyc+ORzh8zrb5pC7n3OtY0GgGmUSmq8AE9ae
	+7UMQEa1kz9i7BL8N1N/7jAA+3h+1UVxEUtJig/8KvkVl3zEoxxiGha96cX7t8CX0ZUkv7dmTNd
	52w/9qqXEZvjJ3hYUHwSeMWaicBNFlwSMv7K/Pb9r8Ckd1TB4sFOIA8ix3g3DCz2sXiEXllWRH3
	+gQ8ZkuMBzso5A03/XkDiLv3VsINl56Anj1GnpUorma00nmDXz1WZgvMD8oWeaI20NE3a4gHcET
	/QLr/Cq7IsY53YueQk8z429aP4eDOeWFcvecDR5hZ+fbExAYMLWMgymIfioS4TlG0q+zPdNZ8pC
	pLHXLDb1TMtu+D9ORcOTaBJxDvpWzKGQmXlXiaD7HZeB3VK34sDYVqbtcjYqUO2vVrd0aPfdm/t
	ztcG8t5J0LgXU4JG86Od7ElNRs9LJuu+vVENerEPNuHKRrRcCw==
X-Received: by 2002:a05:6512:239f:b0:5c1:5e33:6994 with SMTP id 2adb3069b0e04-5c1bc7ad610mr8583121e87.12.1795874044617;
        Sat, 28 Nov 2026 05:54:04 -0800 (PST)
Received: from hekasnap.home.hekalab.eu ([2a00:fd01:82a4:d100:34c4:da37:4e1c:e424])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bbdsm6725546e87.28.2026.11.28.05.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 05:54:04 -0800 (PST)
Date: Sat, 28 Nov 2026 14:54:03 +0100
From: Troels Vognbjerg <hekatombe@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Andreas Noever <andreas.noever@gmail.com>, Mika Westerberg <westeri@kernel.org>, 
	Yehezkel Bernat <YehezkelShB@gmail.com>, Mario Limonciello <mario.limonciello@amd.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	usb4-upstream@oss.qualcomm.com
Subject: Re: [PATCH RFC DNM 13/15] thunderbolt: Introduce Qualcomm USB4
 router driver
Message-ID: <awn29nfzVzPi-HDM@hekasnap.home.hekalab.eu>
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-13-a9b45c69cd38@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-topic-next-20261116-fsm-mvp-v1-13-a9b45c69cd38@oss.qualcomm.com>

On Tue, Nov 24, 2026 at 21:01:42 +0100, Konrad Dybcio wrote:
[..]
> +static int qcom_usb4_mux_set(struct typec_mux_dev *mux, struct typec_mux_state *state)
> +{
> +	struct qcom_usb4 *qcusb4 = typec_mux_get_drvdata(mux);
> +	struct qcusb4_link_req req = { .usb4 = true };
> +	struct typec_thunderbolt_data *tbt_data;
> +	struct enter_usb_data *usb4_data;
> +
> +	guard(mutex)(&qcusb4->typec_lock);
> +
> +	if (state->alt && state->alt->svid == USB_TYPEC_TBT_SID) {
> +		req.phy_submode = PHY_SUBMODE_TBT3;
> +
> +		tbt_data = state->data;
> +
> +		req.cable_max_gen = TBT_CABLE_SPEED(tbt_data->cable_mode);
> +
> +		if (FIELD_GET(TBT_CABLE_ACTIVE_PASSIVE, tbt_data->cable_mode)) {
> +			req.active_cable = true;
> +			req.cable_legacy_tbt3 = true;
> +		}
> +	} else if (state->mode == TYPEC_MODE_USB4) {

While testing this series on an ASUS Zenbook A16 (UX3607OA), I ran
into an issue with a USB type-c display using DP Alt Mode.

TYPEC_MODE_USB4 and TYPEC_DP_STATE_C share the same integer value,
causing a DP Alt Mode request to be interpreted as a USB4 request.

Changing the above condition to

	} else if (!state->alt && state->mode == TYPEC_MODE_USB4) {

fixes the issue. The display works again with both USB-C ports.


> +	} else {
> +		/* Do nothing for e.g. DP altmode */
> +		return 0;
> +	}

Regards,
Troels
