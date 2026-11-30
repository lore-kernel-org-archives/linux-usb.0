Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047355;
	b=Sk8aV/lg3uxTBYpMMMBb5SHbrgcdJDV+2LXzRF6EgKCXoeU4FkM7NLihdU4JcegLoTML
	 vfsbtB2HmNwbF/PABGLm2q0FSKms7MWiUCUXEp2rzDBGo+YyewlT+yLKz7ji8VkFj/SCT
	 nrsH5V9JX0LSTah3BI+aiBGTezCNRoUhCX41XduZOLq8SwzJ9k7fGva53c8fcqb7CXve6
	 ceORpkTeXKe1+Etd/1kM6Lu9oHguOEbxF1DBFjFEKFT+Wq7TKOsTznEc9BAcuv4f2qi9f
	 yrcMiOIitLickqZxxJ1+3ObFhB3Fg9VIljXAhtD2F8DUwh5DRFVpBd8gend9GvHjySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=L1PZOEBPb9BfxL8KeD8iIhEddFoLVoUX/SX3mpGAGqU=;
	b=pSz+Z8OO5J5gEPtAXxeWukeD+qJI240Fek/By5HqZcSpQ8xiPMbDT+h8zNCHGO2MJ0PI
	 0SQE46oR2bnd9OKYyj++9RIghiuWxmZF5Oc89KtnHi/8ZstLamQHa1YVSU2URJLPCV2BV
	 QlIB/OrOzW497r+U/OUTx1xQ2brWG9dvZPZoYfFCV2OyV4LK6iJEKQEF9gmRqWO8lwxg5
	 vuW3kugt3tcYeOYMv5BSellIjlJj/dI7nwwd/TaxUD8WWT0SS/XN2kLCUp9kuVnMdjYUn
	 1g/CUSSY+h2VkWWmzf5gZt8C+Ovmp+oFVg8RDYlzac1NkLljrtZYJ0gv0Jwdk+7ALOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jXK8DooC;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C460B606A331
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 14:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C460B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jXK8DooC
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5bccecba199so10150523e87.1
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 06:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796047353; x=1796652153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L1PZOEBPb9BfxL8KeD8iIhEddFoLVoUX/SX3mpGAGqU=;
        b=jXK8DooCF2JnAzLh9EPeAHu7BGb1oOF+S0EO7ehS01CPJh4bkw3NlDoWfIo8K7BMxy
         GfkTxm9/usQHddGtAQdpIuh34k66PfSji6bNG2ZEpTR5+F99gPXzhSalGJmIlv5n3Z6D
         mFDDULUzTXi/uJGCeGtOzsi1pRpCC1E9VnW/GASMaSnEaO6WdT/CGYUggvzfHIx7/eOR
         4FwO4X9RxERDy2nz8t/XyysuhjPFsw24JAV9UD4/5PbTCiZSFD9TGFUU2b7bEL8kXRIk
         B+AU2JQe2E03wOSkvxz1cBsulAfpik2+A5qD071+gvrrVQWLg0+RFFZtG2MuFdM3EG3V
         f9Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047353; x=1796652153;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L1PZOEBPb9BfxL8KeD8iIhEddFoLVoUX/SX3mpGAGqU=;
        b=ne6R535NGUBFN38yN9ilTqa8UuOR3MSghMV0GTLvvPsq6IARRpwfQJFzER8QLIfGA5
         5J34bXiCjcpkTRgaO/9CsXTr2aucQTBiYws3TVcsmGKjSGn9G0A17diLAaLWM+vJe/55
         LgEuoQFeKyT84Trvv0x9sCCkRmjO973G2Qi8Std6sDdlC9+C5RH2eOYEsmZd+ykBhrjX
         YgtZi9LWhEHFRjcvbzMp51PpXEvvEOG721JOFk8MNVCdPCJGqxNI3IqPeoYXPMGeUkyW
         iZtbYzlDT9AOHFStyx7KPrfd1KtNG9dxjleHEHKfYFcTK8hZl+ElABkllwDNQbId+6Lc
         OFCg==
X-Forwarded-Encrypted: i=1; AL+hErFAnPQd3PmS1ZMOf7TFmxvs5xhAgE016Ko6GPsDA7EhQ/fl0EG0JW9hxJN6TGiWARpN9OzzijrgGTI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2p9vfLTtQsunXo8IDXb4C9aI6JMok7Yrs8+b1R/PazizzEYkE
	GLs3YsIYT0/zilTxYpjpr8uPeJDewuQjeXCEWfY2R5uD6yKo2QNK0X34rlk4Xtsh9UbyNBAK/4o
	WtQhLCHM=
X-Gm-Gg: AZFdTZdzAfN837iM4bG6ggHJ21fjkxgyRQULa84A6fDDwjeOd/WCzaPHpZgUUFDNbE5
	8UwAlAOVx3hWObzscptURhR9WSSIuubDAF05h09cYZMTpzmMRWq/iQDYiO6tk6xKkg9Ms72xsC6
	FkS/bGOiMAEfnHYAqgoZGO0+I9SOxk9fBlyx2cbFB0cUBsi0iEF8T66NDiuqZv2ckBaPvspC+ED
	FSwMN/rIBwc8ltykXkgH90Y7U3ND6sFKJF8HmqzMvsyfxOHPRQIEoE3Z4cLmLfdRrzxrNV2O9X6
	Z4eAkd/+A8wIE4W0NfDa3yMzyYFHgQfy8QDQe5hg29beCqCM9W/CvM5VjnPl1qg0zqc8iOQmszO
	hnY62+h6OGel30BH4RaUfNL8RzXsaVum/7hAKDNwSYhqpfRafazaLSWzBJJi2eKhLUIu4cq21hV
	dAOLQjjGPChL2nGoc+/6EafJIBKGsrVorHPCdkmAoESibgc02GTJKERGDDRWYp11+qHyu6vpZJ+
	QusFhfjSd5xg4CZT6WLSnJquLvr9nqIlJSuh8J02LtB45xU4Ca89oExgu8y/7GyK74d0Gl/7yOw
	GqYIpBOOAczAsvVzcV3ISYAvAh535fxwkIfrSabWttDmHE0lTIE3/853fThLn3lEVE/HFC4+yOl
	NSLCi13hG
X-Received: by 2002:a05:6512:8051:b0:5c1:4839:7748 with SMTP id 2adb3069b0e04-5c1bc814256mr8970283e87.47.1796047351913;
        Mon, 30 Nov 2026 06:02:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:948b:c4c5:28da:e887? ([2a01:e0a:106d:1080:948b:c4c5:28da:e887])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b1ed8b6a05sm41221318f8f.43.2026.11.30.06.02.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:02:31 -0800 (PST)
Message-ID: <c142cf78-9fd0-4d77-a598-18bdc106e8eb@linaro.org>
Date: Mon, 30 Nov 2026 15:02:30 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 4/4] usb: typec: qcom-pmic-typec: detach the port on
 probe
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Guenter Roeck <linux@roeck-us.net>,
 Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org>
 <20261125-topic-tcpm-qcom-fixes-v2-4-6fede9a69f6f@linaro.org>
 <036dc7f1-51e6-44b9-996a-f458a1279723@linaro.org>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <036dc7f1-51e6-44b9-996a-f458a1279723@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/30/26 13:57, Bryan O'Donoghue wrote:
> On 25/11/2026 11:04, Neil Armstrong wrote:
>> The Type-C block may have been left attached by the bootloader, force a
>> detach longer than tPDDebounce so the partner and TCPM start from a known
>> state.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>> ---
>>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 11 +++++++++++
>>   1 file changed, 11 insertions(+)
>>
>> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> index f125ac722e8b..a33903fedfb7 100644
>> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> @@ -803,6 +803,17 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
>>       tcpm->port_stop = qcom_pmic_typec_port_stop;
>>       tcpm->port_disable = qcom_pmic_typec_port_disable;
>> +    /*
>> +     * The Type-C block may have been left attached by the bootloader,
>> +     * force a detach longer than tPDDebounce so the partner and TCPM
>> +     * start from a known state.
>> +     */
>> +    regmap_write(pmic_typec_port->regmap,
>> +             pmic_typec_port->base + TYPEC_MODE_CFG_REG,
>> +             TYPEC_DISABLE_CMD);
>> +
>> +    msleep(200);
>> +
>>       return 0;
>>   }
>>
> 
> +Fixes:
> 
> Then
> 
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Ack,

Thanks,
Neil
