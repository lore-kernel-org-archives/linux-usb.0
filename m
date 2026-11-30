Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047456;
	b=3PVeE5/7ETuJeJvnJ2ZQcHlvUu3f12YOhI74WE4eFiE8dw1dGwM4f+VHvkRHhi+s6KGO
	 7gER79t5fyjVdONAnMpg1dWQHJQGu7D5Ha1ihASa2LuiUT4uLmNdZ1wnjHlKQ7tUTGYMj
	 j81wLcs24VL2EuICdQh9+WDm6g3QB1qv3zh+RLZOCFYW1KC5biHHw5wXpTQWHdaH8Uj/a
	 ytIWkPR0NoSrKQ5Lqm1S0dcFX9EEoKn46VNtDlBdT2QNYH2IwpzOPltBNvbRFlK+3zl/Z
	 c7d0/gEE47vzXC8xPdmdadeefu1rneeIsoXVg2p6KClPuRyySx0APNerX+Q/oZ17TXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7vnW7VLTi/3GSVBdO/z5PYbwzQCBk2xWh3j+mVJBmGk=;
	b=tZCtYYSuJHz4Hb1J0Qct6BuPaj/j1AjpBwI9Qt4cDHf84moCk1s1O0ROJsVS/k+QjvLE
	 x79feMf9fwJ+JSKLmh+FClhLeY8n4sNez8oOKxaMjHnkc5R0BQIDUaZKXVqgaX1+51mVX
	 O1KXQlO+5ig3E0udFDRR8hIEhXbcLrNth/xhsfyMQbO1rO1+gKdgNt3jcSNp+9u30W0jW
	 TR3fxtcZAuxR1eQLLmZ1Y3I3/quryOlA4C2N+z1lO0qZipPWWkZtIKbqn/J42K2vdsVlx
	 jITBvywgYQTPtzK4t/VQUg/+D4VtPFqUt+DuhVRx9QJ4A7XyWhNQm8dnMAlrU68J96w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A08QRu5V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcbEOVRc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87404606A32E
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 14:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87404606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A08QRu5V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcbEOVRc
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD9aPo220678
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 14:04:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7vnW7VLTi/3GSVBdO/z5PYbwzQCBk2xWh3j+mVJBmGk=; b=A08QRu5Voz121kSk
	a0YtBIHeBBC5mTGaFGjjuLcEG3ezkquhBxgal5DcbF3Zh0adZNLmQTqSih43452T
	W5eia8+gUT2iPmqOc/N3F1esfyvdRCgNgRsQwTox66aduxGp/yVzOyqdLVnTM5HL
	+Bs4NP0jnkps3a1B6GhXSuTO4BfcY1seflRtJHLs2lmTj89avszx6V49Oi4szbyG
	yRznW0MjiCHy7fftOmwBSPikeWetm0RzAd5oatO1A3/0UWZx42tUbX76XB+iMe50
	QKU+AqFRG/98/vdwbEeMPkBNO1DLNy9kA1vZXu68A9/WJyHS3RT8UreQFMTkkx5u
	II9W6Q==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyk572-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 14:04:14 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4ad62d600beso1695125fac.2
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 06:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796047453; x=1796652253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7vnW7VLTi/3GSVBdO/z5PYbwzQCBk2xWh3j+mVJBmGk=;
        b=BcbEOVRcpslsdJFcAAYhyRpER56KZgkSvgyWU2v1DfAjAhxIZyRmzfNKfbZeOzXRrb
         w7O8ZrKjH9WYR7ISyKSlha0CUWS08eQkjh227VKqeFFTKeQPrwQt5HHVLoB5Uu0PGger
         oXZr4VC4HZWdM6f9xl9hzvHPe/8XVmoruHPYM2el4Flst0XmH7EkzmJGLi6mlTS1AcYp
         jIkN5DEsZ6tAUbsJwWpTGltY5DXzAmDPfCQyiKosuY6j0xoMMg1LEXCgvKzHcmrwg8IN
         AGGktl8KMPyi+a3YfPFjxMDBgEHWqIPLwI9McI7mi601sKTV1tja1OGhr1Epva9rYOmY
         tsng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047453; x=1796652253;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vnW7VLTi/3GSVBdO/z5PYbwzQCBk2xWh3j+mVJBmGk=;
        b=fxqRhYxrkOuHU5CGKWGM0MOtyaGFGOIX3GMifIzEu31eDGqVs40uKnWDjgInlCNC2+
         qsBq+Jx7U1wXg25/y/RcZw3o6BY0ktgyexBHQtkMFItubm/4wgdSpia+9JUlseaNUF+l
         8rk1EhBGITC6NzxmbRJdOG+cP1rYCqGhabTmaxgkD6Y7qjNLhIazrflOQtnyx2OxeFgd
         1ybdq84mz83QISGk3DzZT1fRwqjav+GL1tUWnxWBnALbw9R6FVy40wJ5JJxWXQU4wb/z
         pDqe1YDXNREReRNIgGYUv2DnM5Y736AiUjcvnfLTFia+Nih2J5juYiDD0yc5iUWUDe89
         UkIg==
X-Forwarded-Encrypted: i=1; AL+hErFe2I2t7bRAeQKvH8XVEeOY40APAvnp2jpJfrlg03UUhQxLVV3dAbtLBw5A7cwRDwgc0B/R4cSkj44=@vger.kernel.org
X-Gm-Message-State: APuU4Z92vLtRDuxjSNPsdkGRrEU+kI96B2HH11gA7YhPTub0aqkAynee
	AHFDuyBeqYcg2CjkZamo3JHsh7sEZKSm9DBxg7AdyfDUCCuOUjUzgUBSZ3gst/T9NaUBnlNhfY6
	7H/vi+MkM7E09dRiwHI15fnHJm/mIEmA/UR1EbTbyaiFQnHo5Gcr4eDfUe7o3S/4=
X-Gm-Gg: AZFdTZc1KffWlAvv0D61pC+MCPJMlTj7y1GB5hkRAvT89C8Xzb0ldlypAtfxraz+ETR
	HTqEuPu4R53k/N91XEhAbFJdQQrWCDHnWJiZbAMkr2bpwzVx4Px8FcjQw25dkCBH/mk86zKnffN
	Z6n1ys/LjLW50FQkuxnMu1cFQzqGG2qPczIlRue0PTX3tMPayC2iYsKmWpZl6/nTeVSQgnx6agS
	WyWVVi6vLodIrHsg0lIUyzLKKbtlAX0PvcAXWxVdcjaW2RNJZQs1qYjUgDyiTQ7sWZ/JiCGRo/a
	dnLFKTixazkqJVlx+cUZy3jADCCSnQ+nrMxc1jgopuw9hvX9ud1GFsXO2WIR43/0e7CIPQNUbG0
	oUgZp0MtsNp5ENxluyDwAfAlhc7ShaLJ9cZz4QCEKNA13KDFP1o3ZyClBqIoo9581Uz7+qB8=
X-Received: by 2002:a05:6830:a251:10b0:862:7464:69db with SMTP id 46e09a7af769-863154ee8bcmr38287551a34.2.1796047453427;
        Mon, 30 Nov 2026 06:04:13 -0800 (PST)
X-Received: by 2002:a05:6830:a251:10b0:862:7464:69db with SMTP id 46e09a7af769-863154ee8bcmr38287477a34.2.1796047452925;
        Mon, 30 Nov 2026 06:04:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aebe94fsm1140719366b.49.2026.11.30.06.04.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:04:11 -0800 (PST)
Message-ID: <c4d7c6d2-6973-4a65-aedf-68ea3ce3c4ad@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:04:09 +0100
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
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Guenter Roeck <linux@roeck-us.net>,
        Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org>
 <20261125-topic-tcpm-qcom-fixes-v2-4-6fede9a69f6f@linaro.org>
 <036dc7f1-51e6-44b9-996a-f458a1279723@linaro.org>
 <c142cf78-9fd0-4d77-a598-18bdc106e8eb@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c142cf78-9fd0-4d77-a598-18bdc106e8eb@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NSBTYWx0ZWRfX2Ip9Les7X0H+
 BIudcCaPcaq+gj3ny/6MQ3CPqWu4/2iKcOs/4Irk+ogNvA2W4aJanUVzS0hCBMpXwIjCvwyo+km
 Dda7TwAIdIwELXVh9tI6eWRv/U06u8YH+bK8M7nmtyz4Nvix5WBtTdO3U0sspGwuHwkaw4dmVc9
 +JnbiKW+oSsM3uCCMIB04Nleoij1UnDPfAc1PsVkHmmeDjbQWXHZnkK1WM7TTh2S8YKJBpTYl44
 FSquuxL53jjratEY9y+/2/sVh2zncV3ejItxF9AVqwdHD77Xj/oIz3QyFS0s4BiPArTwfJ9A0+1
 JrhtESEWz1x9+v37FqrGiuCJVO4FLJfa3vqWpglgdrDdhvQY+rIF9MxdndyEqt54wtLamjOlF+A
 LSPTFL1mV44ic2qZ91jqwCsa3+rPb1wG2PcAGfTDAlGlOfyHWNcifQwxUbD13IvAZeDlp28+xKH
 dfX0VOVyPDC14n29vGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NSBTYWx0ZWRfX5tgaqZVHCvLM
 4c0mPEgbgSMw9CkK9RS7scou8b66klVWu0j9s8dUML0Dv4vzPAxX92saqCLqGXxvsMWqabOcbR1
 pxz78oHzxl9fYR9IlJeUEwDf9VHZXAk=
X-Proofpoint-ORIG-GUID: -LhkAJwpqLsHElWSw69TYdUH_T2oYOXE
X-Proofpoint-GUID: -LhkAJwpqLsHElWSw69TYdUH_T2oYOXE
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d825e cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=xjENvJ1UXdLGjmjEpysA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=y8BKWJGFn5sdPF1Y92-H:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300055

On 11/30/26 3:02 PM, Neil Armstrong wrote:
> On 11/30/26 13:57, Bryan O'Donoghue wrote:
>> On 25/11/2026 11:04, Neil Armstrong wrote:
>>> The Type-C block may have been left attached by the bootloader, force a
>>> detach longer than tPDDebounce so the partner and TCPM start from a known
>>> state.
>>>
>>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>>> ---
>>>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 11 +++++++++++
>>>   1 file changed, 11 insertions(+)
>>>
>>> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>>> index f125ac722e8b..a33903fedfb7 100644
>>> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>>> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>>> @@ -803,6 +803,17 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
>>>       tcpm->port_stop = qcom_pmic_typec_port_stop;
>>>       tcpm->port_disable = qcom_pmic_typec_port_disable;
>>> +    /*
>>> +     * The Type-C block may have been left attached by the bootloader,
>>> +     * force a detach longer than tPDDebounce so the partner and TCPM
>>> +     * start from a known state.
>>> +     */
>>> +    regmap_write(pmic_typec_port->regmap,
>>> +             pmic_typec_port->base + TYPEC_MODE_CFG_REG,
>>> +             TYPEC_DISABLE_CMD);
>>> +
>>> +    msleep(200);
>>> +
>>>       return 0;
>>>   }
>>>
>>
>> +Fixes:
>>
>> Then
>>
>> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Ack,

IIRC you can reply with Fixes: to a thread and b4 shazam will pick
it up without resending

Konrad
