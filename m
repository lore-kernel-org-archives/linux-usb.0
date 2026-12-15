Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342807;
	b=Nqi4RBgcUpMlU+A4PavDCR/G5r0yiKYG7sQR5MACq3El+SVshaqmnc+waDYIrU+DzZwn
	 urFC+DBuF+Gl+NN543Wte/DiW6HJyM/0inNLTtCWK+QlEs+bnqN3a2uu4Ex4aO9uB+/3V
	 1OsGqgxiVshCjGtjxg0+Vl1Qt5onL/kXp3z1jpI9NqJnRdwkLQau8mcFPwCvS8Jte2b8d
	 6Y2gpl0ZeMF2bRRBvY9vh9CjU9K3OcG+rYlL7EBOhpephxnJpRwSiofrdsoFgHnb5mgnG
	 8q+md19+lhSe1V6Bg3ipWsh/pYPVq+hxuO/mnn78tt1O1qxWqMY0Q8PVSz+h/EgteHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0t66+yKw0ac3hENEfsFEWRUEYx7hKpA7vLI1QPnoRTc=;
	b=MU/y4+WglubELlPZDzayF3TnjaUZjYE/IwWPfyR2JITMVEVQYBeWjqP+YEe8mUhVf3ZR
	 FGYGQNPQRfhLJO8YsH0r3oa+7OMeCbqDyWI1hmG7wu4vgtXf60PqBcvEUe4bmSGKRk5MM
	 dqym1XMdwiVy/UwRw8Z/sShe6OauTAXCygG3BTTJJjJJr1QK6WKqQbirxqDY+cheNsqPS
	 8PMkyIBSewejJu5rvZ5H9MO6M+HOLNgnFwJuDniaqEjb5yUvEzXOsm8unLtWj9yd4kFiV
	 5ZtujyY5zhKdSXaqvSEQuvj4ZHhTU9u9cJeri5hAdOJSsgtgxl4A/A9A32Vq+4y82Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g7QDWJoe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CaZAlCQd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6ECE606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6ECE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g7QDWJoe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CaZAlCQd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1CU52602839
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:53:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0t66+yKw0ac3hENEfsFEWRUEYx7hKpA7vLI1QPnoRTc=; b=g7QDWJoeTZB7jF6R
	jvcQHhDSG+LiGPf6J9J2ql2fymeJR4ucrrU8yKZ1604lJnwozOIRwM0Dv5XI+Ukd
	4BmIy1iIU7LQezQj4EMe5PG0j621Xxitg3LAHbJ/vpdHS6sC3GqPnlwYDA7guSIz
	lnU6T1umZJb9WYlav+kOm8ZW+af8uyiLNrl+tBu7CBPWoe5sj2xjyKONRwbT/VS/
	iVB/SSSLD5bfF9qSmCE3kIvElfTnuo0kTt4Z8KdsOgXXSuE7B8MoOL9ZCNrFhuiI
	mGV3wHxsaBWhGN8GCkOdm1Q6AMurN7ckLHOQpFn6KXY3+nDt5Y7fwoOnzYA6KeGh
	Z3TyCA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1ur2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:53:19 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece5baa1eso879061cf.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 05:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342798; x=1797947598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0t66+yKw0ac3hENEfsFEWRUEYx7hKpA7vLI1QPnoRTc=;
        b=CaZAlCQdLMNCTq3Btk3N7A34eSDRcwsGL+HJOyENfNSGUBhm5BZjHtTJTyC4Liw7wN
         U70HbjBShvSK83EIBOp2cQKX8IJTyDF+UeM/C3I/ugf6RLxqM98co/jGV/MFcYIE9O2e
         xOWa4E0sFlUGFe5RA0nflHW5XFUkJ5Ce6M0MhNi9o6lkphQRCq8qMTCYp8awqCzdLXve
         aJMpbHfuDFeJYctitZ+W1rgUAyL1+tnRYCaDXlvonRWATW44pa7w7WhTcIU6PNiU8gHQ
         v23H0X2pkv+F6ojkLAZjw7ylr32x21cVMR6+1+U2weIs9MAONuHDJMtnogLMH4CoDZmQ
         oCRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342798; x=1797947598;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0t66+yKw0ac3hENEfsFEWRUEYx7hKpA7vLI1QPnoRTc=;
        b=ePau1dJVXVKydvsU5qYPFe4+/dbJOEeKKoFLSehekbDRaHG58jysKW93NZs5sdnqJx
         hgnw1cmTNEPtxXJNzuJS5rYl8NfcLyTbPeV3rdkjc2kaevXPqYHn6PePhyYj/p5w3+ii
         70A1f4CR4HAoMD2ReNKQTojC5i/3ztsN2ulJEHSNTYpbWaOtXcFQ01s/rp5ZAFhAQTqS
         x+ef6M6ll/x0SdqxVmOsIL1ufB+odcbzkev/M0i7XV9nd4Uc5NBcS419N1qmpmjFWyH0
         MBT8nOJdO80iUFtkgEXOg+9+2k2/Aqt3Gnj+5zq1tQHG8ogmKNQQqtulaGhsfDHxaxwE
         Rztg==
X-Forwarded-Encrypted: i=1; AL+hErF5qC3up39myGkOv72jDKDQkmGC+FSUglkg7fGn/ZW3sTJ6gRz5c2c2Hzu9Q3gLKW8UR/FNJou0FGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7WPrbumVzXWK9EvodBcq57p4LqQ5Zyf+HvQ/uLKJzz55FSnPv
	c6H+0/SBtfcm9CIZ1Y08vudR4ehxpo9lObDwasVI+qIxRkdwVUjvwJnQjf/ZtNuYQj2d5xgzjNb
	tUGFA7S7vQz2qxK6ws9vO71w5MnDYU8vfuyZK2rX7OUDnN81wM7Vv4yxvBIyN//w=
X-Gm-Gg: AZFdTZcKlH4/nuWv5WsHesAJOOobYTFEuXC51MDxDgDgfQzNNtR+8uHb8vGNkm1JPf4
	ohIP88LDR2bOKV0q7P7KHXe9Yar+Z80KCM9rAsBE0qWi3S6rez2rVIOjkSkgZj9NtTGWufvUOHH
	IF0wAfQn0vHMDKteRiR2EDuyoEbQTmt8g5RWRKi0G0dZ8GigEmll0bzMixnuAwVM9hDb/KvAaZw
	5vGeGkybwYaRm2S0GafHy43Nffnye/6wzcQPT28Z3Yh5Af+D1bejR3lsGw0m3fLLHM7ukhpLoO+
	F1UTesKb5zB+daVRwjvd2bI1V8R/k62XHGC9hlK+w8M7/uVlIlkRAJlFnaS3jx3AYRYA8fChV5S
	zBg907cq2ecCQfuZf589nDGNzQ86u0U/hqybkX2dRw+Le67GG9B3V9iSAvV4saTfRjcx5tHI=
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr179712461cf.3.1797342798508;
        Tue, 15 Dec 2026 05:53:18 -0800 (PST)
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr179711761cf.3.1797342797965;
        Tue, 15 Dec 2026 05:53:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d5395sm63225966b.78.2026.12.15.05.53.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:53:17 -0800 (PST)
Message-ID: <0b411bc5-4f3d-4358-b435-8fff24ccb8a4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:53:15 +0100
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
Subject: Re: [PATCH v2 4/4] usb: typec: qcom-pmic-typec: support wakeup on
 attach and detach
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
 <204cd803f0de99e423fd3932f4b2e655dd641b2e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <204cd803f0de99e423fd3932f4b2e655dd641b2e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX+7zCJWaohJ8P
 NVO+y6hCImtG3CRGjisWMfmcJpG/3iF8mHJaOatGZdE0/b3yS7W8nUQBflcTfRNt4Na9mpEtNWG
 MAGNxtacHrLCBM5+hPA5uNLpNfiGTSA=
X-Proofpoint-GUID: 7SQVmm3DCTaKI_rkfp0maBLptAcHWa7u
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b21464f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=y2VP_RHBjeeOjCUYa2cA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX+9scYbePhxdW
 0unyivdCZlFcST3QCGNyET4UMWwB81HtDwsSPIJgXZ8ZJe4mq4l/E+LfqqcqdUYz3lNSMh4T0I3
 5g4tiTEPyunr1yRTV1Elf5ox2Q94o1NQQV3vU/4gtK+HV7jKCr1t39CUoRNItZGG4QqJVNaMW2e
 VV5j6lu3strTiU55wUOpq7vHW0R2LWGXpQdII2GMcn1RCsmNxrLQfR4IkrlftRzm11zv/NR9/LP
 MpbSY64Ngq+lEVyc30U52aKFsHHEbQyQmEQ9EneZs3h9bvto/wzfOAHnQfDgXZ6CNz9pAUh7bTD
 pLwcsN8o6CH/R6P6gZuwtls8Rnlma9VGXDHKnebhIoOLwAhURSPkBqnuozegwmqLG3UR2j3eq6e
 SWP/aVB+o4MwDi1yj68xNBg1ykVFEgj/zYL2JjjPEBfsgWKZG5nE0lVMrnbQS1/5QqWir3+7JjO
 37oI5A877c5A2TgcSpQ==
X-Proofpoint-ORIG-GUID: 7SQVmm3DCTaKI_rkfp0maBLptAcHWa7u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On 12/12/26 12:19 PM, Vladislav Poplavskiy wrote:
> spmi-pmic-arb masks non-wakeup interrupts across suspend and clears
> their latched status when it unmasks them, so a Type-C attach or detach
> during suspend is lost: after resume TCPM still sees the old state. A
> charger plugged in during s2idle stays at default USB power, as the
> charger driver finds a BC1.2 DCP, and no PD contract is negotiated until
> the cable is replugged.
> 
> Make the port wakeup capable and, when wakeup is enabled, arm the
> attach-detach and cc-state-change interrupts, which are wakeup sources in
> the downstream driver too. Wakeup stays disabled by default. On resume
> let TCPM re-read CC and VBUS, so a change made while wakeup was disabled
> is noticed as well; flush the CC debounce first, as get_cc() fails while
> it runs and TCPM drops the event. Report attach and detach as wakeup
> events held for long enough to debounce CC and negotiate a contract,
> which also aborts a suspend that races with them.
> 
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---

Sashiko has some concerns

Konrad
