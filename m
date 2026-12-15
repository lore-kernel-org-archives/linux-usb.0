Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351686;
	b=ggrUCadqMUaHeofZ21jQwQst1dobiMzhk1mJU92UmgawHC5766FCCWWhy2PL1a1b2L5i
	 iaegFGL9BHRi4LuN+utal8dAVtZtWd1mCklvaRq2pp4PXpe6utK4fQh9McyArdBZq7V7S
	 I/+zjVyeM8nY+o88OaFMFFMW6xX+0ugej/fzlocaWCe563ub1fIiNJ7QS4RZ/fD0E1r2J
	 lMIhpxg4ssmcmsu7L5E8G3VWFwNBuRGb9QtpIpvY5ll6hcW8VNH/hT7RhyJHw3NHchxxz
	 k0jMxnV9UXmqDLA8NrAAxlvMtDaj0XIqcJpKqH/7KW0imAC6ikkC9Mjf8EKQi7lKiSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2bjVlt21xRlp3Yu+u34gMnndumGmh9ifMMw977+YnqU=;
	b=QRHRMtCaS/y+Foz7e8fvmTJSDNWRuh8TgCBTq3eUraFMws2BepQxg2XkDLcKxxSdkX7o
	 q/a0EXyTZu2K+wIGP4AAd5BLy6pIhrgTQapCOeO60O7HBqmj1tns8WmI9JVp0ihsAn7Ma
	 BuoHOn46BsxwnbGQQ6+nc2t+DKNDqH86wINgWmqUQX1y0+F4eeL4zHKrlpcKBZd7SdEV8
	 5ZDg87Jda/GbKNLSzO3shwNc+5TvkpnHzDdO/h3Pof2anrO9/TwSxfP0ZKnNQ1qRbCf7h
	 Xz1tb2lBu/kWLsnrhGE1KCmh0zL3CZD8pi0hw7zFe++zjVbnXoamG/eOhda9jg3eTVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iFROpxwl;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFF7606A324
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 16:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBFF7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iFROpxwl
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so7554415e9.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 08:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797351684; x=1797956484; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2bjVlt21xRlp3Yu+u34gMnndumGmh9ifMMw977+YnqU=;
        b=iFROpxwlrPIPWn4YtFunoM4r6eKGnr65QGeqNvm5rb3om8OpJR9CDPYJuymiKG2ti8
         nnRRI/iSBMur7qtXDHOL4kyiYuTVPJcRRuJjmeoxVksh0JN8isJ9sCDvEZuhaQdpJnkX
         85I4G6y/PPeTs2Pbq5SxLYK3Y5d36gg0AwDoVn6FXaXjTzIcTMr9RT8gksvZi6cQ8isa
         3NUxCwPv/9O4uVnwy0b16y/GLt0gxBb1C3qXGi4eZV1XW6VbF1AH+vTLHxRVELakjEMc
         b6nu+nMYJfwG91ZpafvZawUGTLiADubFSgU3ULiIE2zqtsSjQdtpv4YBHqASuZjDuVXK
         YVzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351684; x=1797956484;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2bjVlt21xRlp3Yu+u34gMnndumGmh9ifMMw977+YnqU=;
        b=nIJVTjjXoOSDdCnfy6px9kR4T6Lmwi8cU3jhTx+ziv7iKpU4sfx2dv1nY5KvIYnUfI
         uBwaVAqo3qr/SyhyJVaanMmIJmybhYs4/QbEr+JUkngvt13AV0nEi0+VVwYA05whrnVN
         98GAiRFtjM0deGp99jfiMJNHHHnNj2kypFZnlif6gW9MshrGvj77MQ0lUO96E7nFjW9t
         jvpcbxb1Xjf7Bs2EG8wFuJDlCzT5rZxlPbJd9B+RRMFJIMijpo8wkOqL2ona4rvKNNDg
         /O5qS/q1+gqxsCF5v52e6uKvvkrRCSTWg1uBHa2zAd6JoMveLtDf1QC/9GS5kTEy12yA
         XBbA==
X-Forwarded-Encrypted: i=1; AL+hErGpg1rpIM58GRq3MLCAkBuSFA7weREKfoL7wNBi0b2ULdJOIXQYPgF3+AdfQA2w7EoInm1Kldvepew=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU9SvgjNBh3v4LmTPYPLLa4gEhvqkbKtiaXXgk8GK6aFhKOjSC
	UwwuIA0MGWJ6DAN2aNbGRqP0oNCmUesn3VwDUsmD37W5edIbs+vuH8ubEIWRRW0Y6bU=
X-Gm-Gg: AZFdTZfyQ274gPtxwTC40v5pLk8wiEkf4zeD14vqplSE7iaYIPqg7jijPLzer0Hs8JN
	4jwBcu8/TWC5R/cDl+SfCFonX3KlylQ8hY3R5buq5VQHWvlbT9O4QJ4aCvp2Yk3j0K4Ldl7/Zw0
	IqVTIFHb0CYduQDiAa/zsaOFN9sEV8ryB1vY3QQtar7RxoMf1MfEK+JouOBjaUxxrGeA43P0yTz
	6w9H8f6x+NzrEncl4IxMVYq3uCbvVxiPSLQR1uOgyamLVEd8khLM4OFmV7SyczE4+RLVer7Ag6g
	sNdKNpjeK3NbjkvjTq4aqkSwAD092aozARo7IDwRDzufB58XEx50eVqchVSiBZ9P6Xvuz1LU8JM
	dD37sw4OdKxaX5BSX5sKiajp2ADf0ZKTKmmzeK/Sx+VPH+WNlqzOF4Rc6G8/+mCWDwVBqfgS8NI
	tfslbfK2a/u5F1+0htjSY8LDSuIvVlcSvDs+I5Q7UWFU0V2rGrFD1F0QD7hTRyHcwiR41cN5M+Z
	LM4IBtQNcHp+WPfkUjefFNTgrm7sIWJmFxlulx7CoSF6ycEznzs6APb/P5z+U2XEgGlF7QzUicY
	q/s5uO7jHQly22gV8X5m8MFTAi2YnplrA01RDuUDSLOHh02nUY53iPfkPzG3JLta
X-Received: by 2002:a05:600c:c16a:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd8c058b2dmr48285555e9.0.1797351684179;
        Tue, 15 Dec 2026 08:21:24 -0800 (PST)
Received: from [192.168.0.167] ([109.77.132.124])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm1232015e9.2.2026.12.15.08.21.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:21:23 -0800 (PST)
Message-ID: <df89a6ec-0ee2-4604-a35a-fe0fca65c983@linaro.org>
Date: Tue, 15 Dec 2026 16:21:22 +0000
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
Subject: Re: [PATCH v3 2/4] usb: typec: qcom-pmic-typec: pdphy: send Hard
 Reset as Hard Reset
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
 <dedb194e606ff21520ac596c5c40e8fc29ddcd21.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <dedb194e606ff21520ac596c5c40e8fc29ddcd21.1797346316.git.vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 15:09, Vladislav Poplavskiy wrote:
> qcom_pmic_typec_pdphy_pd_transmit_signal() selects frame type 1 for both
> TCPC_TX_HARD_RESET and TCPC_TX_CABLE_RESET. Frame type 1 is Cable Reset
> (TX_CONTROL_FRAME_TYPE_CABLE_RESET, defined but unused); Hard Reset is
> frame type 0, which is also what the downstream qpnp-pdphy driver sends.

This paragraph just hurts my brain.

"qcom_pmic_typec_pdphy_pd_transmit_signal() is setting 
TX_CONTROL_FRAME_TYPE(1) aka TX_CONTROL_FRAME_TYPE_CABLE_RESET for both 
TCPC_TX_HARD_RESET and TCPC_TX_CABLE_RESET.

That beaviour is incorrect only; TCPC_TX_CABLE_RESET should set 
TX_CONTROL_FRAME_TYPE_CABLE_RESET. The packet type for 
TCPC_TX_HARD_RESET is 0 therefore don't set any additional bits for 
TCPC_TX_HARD_RESET."

> Every Hard Reset therefore went out as a Cable Reset, which a source
> ignores: when SinkWaitCapTimer expired, the sink sent two "Hard Resets",
> gave up on PD and stayed at 5V. With an Apple 30W adapter on a Xiaomi
> Pad 6 (PM8150B) the adapter never cycled VBUS before this change (no
> vbus-change interrupt) and does after it.
This paragraph is fine.

> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> ---
>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> index 435e07659..07eedf280 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> @@ -199,8 +199,8 @@ qcom_pmic_typec_pdphy_pd_transmit_signal(struct pmic_typec_pdphy *pmic_typec_pdp
>   	else
>   		val |= TX_CONTROL_RETRY_COUNT(3);
>   
> -	if (type == TCPC_TX_CABLE_RESET || type == TCPC_TX_HARD_RESET)
> -		val |= TX_CONTROL_FRAME_TYPE(1);
> +	if (type == TCPC_TX_CABLE_RESET)
> +		val |= TX_CONTROL_FRAME_TYPE_CABLE_RESET;
>   
>   	ret = regmap_write(pmic_typec_pdphy->regmap,
>   			   pmic_typec_pdphy->base + USB_PDPHY_TX_CONTROL_REG, val);

---
bod
