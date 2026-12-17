Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527282;
	b=IMjb17gfo05ovz9kpG4AC/8L9gIcWyQiHhNqmDQDHlR6gvY1BD0p9wQqM/FPixBL/DHC
	 2o/5PDeiBftPNo88VOK/Nr1Qv9/VLAiYOA5zhoKby702LvZjAypP5o8p0EltyZRoV2q5k
	 x+wQdovXn54YMDjpET/bttiUqn5xiixbTiROsK+muSkjWz6AXrTDjcKyrRZJxUYv6KzDA
	 rZnVbUV7WoiyeKtjXIPe4rRhOEUmEgVn5f8fUyHt3+VAHfAvc1EA7HeH4Gzvw8JUVeo01
	 qDsruY++lrT0PCWFH7lPpghnr9StWCPEFAu+EzzFhYXf07K7bBykpCOyT1BY7Ce44mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=f81YPphxrNpaL5GZmLZr8+hoZUpiwjK3XSXW9qinEVA=;
	b=Wwr/lWEmtctfrwaFakYuxEeLXXcEjj4pzEwFxSiRfpJ/v8PM6hmXxk54PRQtJNTUJ0iY
	 soyRKP4ajWn7ZG3oW1z43PiSWHJXa/lRkGh4DhzryDYwxS9VKZ/2kUfy0RR4NpvMxR7r6
	 xs2Cp2NI8z+C/94fiEADHPjQtn28rL7J6RZJw1WUWot76gvP0UZ/B6upih/5FyY0XjnTE
	 m4Bov3xHWFcumL/1QxYv5qOC7yYItp5hIIYWHVf7EK780FFCsviyAFo4pRD/KTpRDN7VE
	 XaEMoo1hsOhdUm/6SOTXDgjzf24vSC+3rjLg1RqrvbOJ6z+3fJYI/OIyy+99JsRwKMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dzAo7yji;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4869A606A323
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 17:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4869A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dzAo7yji
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so664627f8f.3
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 09:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797527280; x=1798132080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f81YPphxrNpaL5GZmLZr8+hoZUpiwjK3XSXW9qinEVA=;
        b=dzAo7yjif9X7LdNVvdX8Ez391Q/xxQnyDI5SxdcChgc/c0WpGUERXbfzisTa8tuv7h
         GAt9TlYXPUjkgTBzjfuvygIkJxUVn5/PFZ1Y+4p8whhuANkQZFDcnbqdBxvJI0r8f+88
         0Cw9/XmCRtQpSgLvXLQ5+xpQLAL6FZtkrUaL21DI+aRSfdcQ/68Zs7qjQQi1PKcmrq7L
         d+cQQV0hRf4ZQjCHy+Vn9Ho0OOy4oo1HJe0qww37q1hsA6Wm/tXBgE7cXm6LOx0uAMGX
         cdVHc6a1P40dkF8knhaPprDGwbMUGpFG76icxkLKobyWJHr4hB5XqAFGoOpt2cvN4rO7
         SlOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527280; x=1798132080;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f81YPphxrNpaL5GZmLZr8+hoZUpiwjK3XSXW9qinEVA=;
        b=jONLdoKVWjvB/UIBr5o+ru/EgtzgRWWf8JQSEcJvfmr2hUqcSd4Y/plzMDTUzkzXou
         BcySG7r0P6jTb1t8zRL9Wo7N/56Jeb251kLBq8enIu7tK3ZLvYiRXCPc2rRbhFMLxgrs
         0PULCA7qDoWxhYe+nT44QDVdTmg3/tLqkC9zuz8V89BK9GUAmxlGiFOHaddhcYH4pPvL
         mGrT25vVnFKBqLpXCVcwnZy/trsdLm/FSB/uFjlzAOhZElkOa85R0Iig1n/AxZdGbcuo
         /mkPpZhjVmEFLWXmd6KmPQ0KzZ3v710Y9es14GgYErNCZ9M9V8tBKa0qgZicNm6feVZ0
         FToQ==
X-Forwarded-Encrypted: i=1; AL+hErG7mGj3StLTbbYyf26HLFoLZYmq/2b3WBoFmd6/jT3B7MLSRuvecYinEyT2B9nW4wGvgHEqqROpQDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE65FQHsHa1SlzC0hZzeKaUp/isSkTF9r/sdAMA0rmsWjIdAgvs
	gaXarf43/RGbnXDAwR42ERAGuNVkaUAgFJjMCdpu3/adiGm9PytxngJWb8fHjw8WvZo=
X-Gm-Gg: AZFdTZeHk9H8t6Q6dK72QiRgcMzELEx+k452htUeI/SVX9pQn5vHdP2xF9T9/61N7lb
	5TtedDWSxzngreiPC3/alX2T7CV1asTw6QIQQlGpv+THcmf/xt6sWld6jzfQmozIQwhMcUUOL2y
	juj5UWYUqUj4iHVzfKAWrajldbNnKtogkjZr/0SdFiSDxZr12dAbK9V0zL2VCWJ8cAdQpHu1sXU
	75gCoqq0+q5jzK5y7m0bXXBwuDtSZtx0/m4H6ulKvOoqC7bD1HZdTSOzs5LuzhUiXQcbwG/3u+N
	DNNOXZFMiFMu9JfjLwjpLlTLfdIEkrwebCOwgpI51NmrT6zh9p0OFboVAokekUsohkDbBcS3tNg
	dl4BTiwd5fly0tOvWJnK0cVkXXxvvIRnWiPlTjSdrBwLLyHVnUYq6sHwz88D3T/p2J4izm9v/3T
	XyF3mttAKqL1sMuksd04MiE31LiaWU28lisLBWxKFiuroYDbD+oH+v+HqxfBHolizKsu+IYnPGj
	dJUIWFfteJQHMXqzml9myc84vgr76z9CEGNH+vCcxIUniLi8YPhKDvUXzDPtdnAth0CW94Spcap
	FGyc2OkVVqBMDV2xOxg4PKxKhh3amSIWFjjckSsTLDYD4cvLuNJLeAEkydkSij92
X-Received: by 2002:a05:6000:2b86:b0:4e8:c223:fad5 with SMTP id ffacd0b85a97d-4ec1edca98amr2940613f8f.22.1797527279566;
        Thu, 17 Dec 2026 09:07:59 -0800 (PST)
Received: from [192.168.0.167] ([109.76.163.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm13318829f8f.0.2026.12.17.09.07.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:07:59 -0800 (PST)
Message-ID: <f6a287f5-a924-4051-bf74-275dc1ed97f7@linaro.org>
Date: Thu, 17 Dec 2026 17:07:58 +0000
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
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
 <ddc2c343-78f1-4728-a847-51a14ec2334a@linaro.org>
Content-Language: en-GB
In-Reply-To: <ddc2c343-78f1-4728-a847-51a14ec2334a@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 17/12/2026 17:04, Bryan O'Donoghue wrote:
> On 17/12/2026 11:58, Vladislav Poplavskiy wrote:
>> On a Xiaomi Pad 6, TCPM can wait for VBUS instead of powering a USB-C
>> hub. Before CC debounce completes, the PM8150B can report zero in
>> SNK_STATUS, which the driver interprets as default Rp.
>>
>> CC_ATTACHED can also stay set on unplug. While debounce is incomplete,
>> check the PMIC's attach state and report open only if it indicates a
>> disconnect. Otherwise return -EBUSY so TCPM keeps its last CC reading.
>>
>> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
>> Signed-off-by: Vladislav Poplavskiy<vladislav.poplavskiy2004@gmail.com>
>> ---
>> Changes since v1:
>> - Check TYPEC_ATTACH_DETACH_STATE instead of always reporting open
>>    when CC_ATTACHED is set and TYPEC_DEBOUNCE_DONE is clear.
>>
>> I tried handling or-rid-detect-change. With no cable attached it
>> fired about every 35 ms. Masking state machine changes stopped that,
>> but TCPM got stuck in SNK_DEBOUNCED on both attempts with the hub.
>> The PMIC reported debounce done with SNK_STATUS zero about 130 ms
>> before the PMIC reported Rd on cc-state-change. I kept the existing
>> IRQs.
>>
>> I tested this with the Hard Reset and wakeup series on the Xiaomi
>> Pad 6. The hub worked at boot and on three replugs covering both
>> orientations. On all four unplugs, register 0x1509 read 0x01 and
>> TCPM detached. After a sink-initiated Hard Reset, VBUS returned
>> after 0.85 s and the tablet negotiated 9 V at 2 A. None of these
>> tests took the new -EBUSY path.
>>
>> v1:https://lore.kernel.org/r/20261217064531.71725-1- 
>> vladislav.poplavskiy2004@gmail.com
>>
>>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c |   13 +++++++++++++
>>   1 file changed, 13 insertions(+)
>>
>> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/ 
>> drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> index d433fc3e7e56..ea2376e68154 100644
>> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>> @@ -388,6 +388,19 @@ static int qcom_pmic_typec_port_get_cc(struct 
>> tcpc_dev *tcpc,
>>       if (!attached)
>>           goto done;
>> +    if (!(misc & TYPEC_DEBOUNCE_DONE)) {
>> +        /* CC_ATTACHED can still be set after unplug. */
>> +        ret = regmap_read(pmic_typec_port->regmap,
>> +                  pmic_typec_port->base + 
>> TYPEC_STATE_MACHINE_STATUS_REG,
>> +                  &val);
>> +        if (ret)
>> +            return ret;
>> +        if (val & TYPEC_ATTACH_DETACH_STATE)
>> +            return -EBUSY;
>> +
>> +        goto done;
>> +    }
>> +
> 
> Why not move debouncing_cc to only flip false when TYPEC_DEBOUNCE_DONE 
> is true in the ISR ?
> 
> We can then drop the software workqueue and just have the hardware event 
> switch the value.
> 
> ---
> bod

In fact logically the debounce_cc flag and the workqueue should be 
unnecessary.

All we should have to do is interrogate the hardware status and report 
if TYPEC_DEBOUNCE_DONE is trust/false in-lieu of the existing software flag.

---
bod
