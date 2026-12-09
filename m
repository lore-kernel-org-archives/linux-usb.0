Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808157;
	b=tyQjCW3WnTWOEJgrbm5tmV/QEwmh6N/bf34Dj188jyI+ydbjHb3ZC8ETnLOe3QXgUAvq
	 610NPKeHAKYGou8VX7f+IfhxS2KPafoQZZIbPOZqJcxFxZBE1pUj0KnZyZaqQ4ojmGKHS
	 I4JbrCrtuXiZy7klLQHhEpnN//T5RjysHhfUnCu5wqW3GeRYfhDsiL2+9Ic/vP1FFXMDJ
	 U0b2EX5BVDZXkKyB7KhOY2eSBDu4xqOFVM0YDd5Zb/WHgLX66xQj0cPcM7hKHa2XhPy21
	 CGR8YhpLlSromGOdLcfi+Il8X4XyE/0ftU4hVRsllm7/LgI4c7+mFUSx0sRQDd/8+GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=;
	b=jZfyGZzFR9Fr6YBwfFQMV7E15xJTq4gmYKUOAKfxVim/aq1gWjWM3MjzifrDMSq1U4sy
	 QEuKmTTelwENY2tYtOEgbqxxnqPUdQYFiKpb2C8z81sStjNOSBfkE47mR/Ygng1Uv/17z
	 1Sc2DSBAz0+XuuFYq+15/oTi29cvSWdT7Xbk1yssHupPBzmaO/q+hpETtHf3dKDk1ugwa
	 qjrhs3s0ogVmILt7WLDGJBlW1c49irGpvqpiyg2zqZo+YehwI1FI0gwiQydsv6+e4LPfj
	 jDHR4Xya7l4AePRn7+auTTifYLv9Ac+VtnVC4r7SAOQkVENBMxFcCMYj10vrj9JQ9ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GpTxfXKD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEqssIoS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AEF606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 09:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8AEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GpTxfXKD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEqssIoS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aFdf1011761
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 09:22:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=; b=GpTxfXKD67VOqqe6
	OLYYlxSeqorQtPWCteXTfEXghPhy+zCDM2UZzqUUzX7Nx+gnHmymNrFfW89owcMr
	qzHdATGp3RrxSr6NT+Ry5hrwWnCGwomQQRdMGoz5bCaMHDdVo22qm/9WBdbitDCf
	U19dHRqGpW+sGohKBax9INq7ZphSIlvlQP9tsQcw05S82i5P5PKZlqZRl9IjqrPG
	vj0cFTKsAkkSDq0U31D6n54CuvTccF5AzDtv1kC7yHuuWxWhspmGjo/46YHzBb6l
	p50IWNUgQii55pcTYdud4wscdMiUKwVk9Kk0Lvej2TCGoezcY+uXopsx51gRB3PF
	jkSyug==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresan0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 09:22:35 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2d54356fso1818891cf.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 01:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808155; x=1797412955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=;
        b=UEqssIoSJVA0jP9LuKlSkl6pIAXpBf14UD8+0yTklokWTjj/JL4GVbGjfsdbEsa/jh
         Xb4rOmatBCh7q58Eu3OYsZcA3zDi3BMAdCqXYPd7UdcPIoIqt1h4nAbLyNZVvUs7gODZ
         IPZyR5NrC4CsJLcZzEBC+kBGV0Qgtu8QVxh8sl7xi27/V4eRojtl7hlT4s5q9ANO2odI
         tWs5DeqX0NmeJkuPpptJfbTR9gYe9+Oz/i+YcS4nStMriLVvJRxOjxZggHJRwiHE1BOm
         b6NpDkXSrFvIWQiPVBR0Nt7tPon7Wy3bxKhpN+XhspxupTS+RYoB8WAp2eMhPklTA2DK
         UOSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808155; x=1797412955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=;
        b=TcojwfCiVl/F0nFxKXz7aWGKOGwbLQ+2WH5TIrkpSnKGwhc4u/ghYqZP+idB1BSQcX
         n9BZG95XdyxPG259OmJfB38qmXVCGOLE5sK9EGk04GZCW5R3cpATV6JhoBqhG5E31CGE
         2QhVjmcnknOQVq/ji/r9opzEtwdQCBezX70dGvh28UKcmURoJamNEv0JwMNvZCiNi0Xc
         7vkZThxaimKv5z0TFLcjYe09r2zO8QcruwP8/R6cBGYiOlrwE5nJviuxWVihIH8I4tfr
         y5StwTvezwN7B5y/VQFeMzExpVQHUKXjgZTPGAH4TzJ5oRV0usxw/ZXQ3Vvt0j5CuZ6z
         f+RA==
X-Forwarded-Encrypted: i=1; AL+hErGeYFRpufNjo+gjq2wIEdauDZMzEwRROEPGnabd2GZDymJ3APFybJrcOexA8GNw9o7Z85/iOv4wvOE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IXbt+smnKYYs5INBONyF00dijom2vhyeuRDOuN4/njQMj9Fjj
	XDs8ie3ke6PcDGQyt9OqVO4Rg4RV2yO08tVWic8TTBtLU46hSN2LFYl0oUkJ34b60Pvd9unzEVO
	mXF9qFYG7NQUGPp6N9jIcGDkNgL4oXyVQPLz/bhDAGy0S4a+uMRRDZKAb4sn0boc=
X-Gm-Gg: AZFdTZcsYHcoVWJPsndQubrsfHnnRM/dt7JSfIR/1ZkBuPTSM37+jjfG0qCorDLhN4I
	7XR01uOwWWK+ZtuVmogGBxu4U06iBowf0/IY+baYQ25hf11QtwEAg3QQ2di4cDw0522WQmUAbx2
	gUypxwcRHYSN/mFVC6+pHDcwl8uLPBKBOQZKQvEkx9rqMxG/g4UPKarPZtRiv1EFXEDG1xkRhXq
	jlmtXdLiUxxDTjaNcNDgZhfxRsxflY7bDbEViENVtZnFpSWDLwP4APzrWXUeTE5EYcNTB+vLmjL
	xK+rPwDfoWjcBhwt8vzzzvSbVjuxPWNC078ytNZsU451WpfZCdNG/oNyCmuDqe93orNGdAuC0LT
	XtyaHNH44tPlAeSPya/3uk/Q5+7YdDJrrPubAiXJ1Zc4k32WEWdHh73tOFjl/tZZRYNZzRw==
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr24787641cf.1.1796808154988;
        Wed, 09 Dec 2026 01:22:34 -0800 (PST)
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr24787331cf.1.1796808154480;
        Wed, 09 Dec 2026 01:22:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf823dsm61939666b.37.2026.12.09.01.22.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:22:33 -0800 (PST)
Message-ID: <638c6e43-7146-4d27-9ef8-38254e4e5932@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:22:31 +0100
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
Subject: Re: [PATCH v4 03/14] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-4-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-4-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX7AjuDqXedxFK
 Hz/bmePAFnskDPWKbHdezxnE70vX++oVUusPNH0F9EYhQn04ZWBnwqV6A/OMQtU1NKaf7BD5yKn
 FyTaB7W2HMzN0I5Jzu3GpWpKGFv5kDQ=
X-Proofpoint-ORIG-GUID: 3fKcsFKS4Nb7pWwhgFP-0YjBMYJVVXnP
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b191ddc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=mpaa-ttXAAAA:8 a=bf3effRWAj9pZz7wnkcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX/GBGYSCyhBHW
 4ktb56SKZN7h/h40WvpxLI1vnKiivavHWTDcoj4t55NqBT/3ONLM3hhSstALOh3TOGRCikJGG58
 i993TklU9lAe0lqcNH5Zw4EGTueo+D7Wh0df0Scj1oFWWvPxseUrveF1sKmkQqd0YhiRSokdF3l
 Ci7cgUZh6F6mG1vRihbv28G8Yv6CbTYCcvCYl5I/5lon560M0zOUP+qTS1nrainbxbTcXPtwWcP
 Z/R3Rajgm0794QPA4+k7wMY6vQSeSvSAG0916woXmarI8eaCT/8ZMCxYkDE9umPZa3pazPXlF9O
 NzFnsza/XKx8LSa1PtE/UBjIi451bTMjJNWu157rcB3Xg1vpPWR9S3vEqO8vpuU6enDyv0xgLam
 +aLBMJIeBGroaoO2ZcZJLmmoUR8MXrxQ3vpd3MnnV3tsgmQNLB3uleDJ7LfQwrRaC/xlFJKhmA4
 +A5iV5jprcPsEkLkGpw==
X-Proofpoint-GUID: 3fKcsFKS4Nb7pWwhgFP-0YjBMYJVVXnP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Currently, the primary interrupt request and work initialization are
> handled inside the backend PCIe driver (pci.c), requiring nhi_msi(),
> nhi_interrupt_work(), and nhi_disable_interrupts() to be exposed in nhi.h,
> and requiring struct tb_nhi_ops to provide an .init_interrupts hook.
> 
> Since the interrupt work and ISR only interact with NHI core rings and
> locks, they can be made entirely private to nhi.c. Backend drivers only
> need to discover and provide the IRQ number in struct tb_nhi.
> 
> Move the non-MSI-X interrupt handling into the NHI core, drop the
> .init_interrupts callback from struct tb_nhi_ops, and clean up the
> declarations in nhi.h.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

[...]

>  	/* In case someone left them on. */
>  	nhi_disable_interrupts(nhi);
>  
> -	res = nhi->ops->init_interrupts(nhi);
> -	if (res)
> -		return dev_err_probe(dev, res, "cannot enable interrupts, aborting\n");
> +	if (nhi->irq > 0) {
> +		res = devm_request_irq(dev, nhi->irq, nhi_isr, IRQF_NO_SUSPEND,
> +				       dev_name(dev), nhi);

This renames the IRQ (which is fine I suppose, but it's an
unmentioned change)

> +		if (res) {
> +			nhi->irq = 0;
> +			goto err;

Sashiko warns this does a nhi_shutdown() before init()

Otherwise this lgtm

Konrad
