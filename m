Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360066;
	b=hQX//xYr2oS1vbrZrCYja92g4efveybbWQPzOnG4U+lQzNo0mbzkDwPtF5BTVBPBFSet
	 Fb/8aAMzt7V2hcv3RKcyUYR3OxVSx+67vbPfMbpGgIRdaLaJul+STd5XGdeHutotuXYDp
	 FhSBi5EfU9Yzn4PTrB3NR4YsB/MZ+SMjlA4L6d6u5Jyjh4N3udghB1lmLfv2/mMmBxX59
	 CsEN1sQVzW+qvwOVltwrW6GzVl35eH+k4kIp1C+VksYBVSKEYy4xuvV0dAM5gt+K6KZp6
	 G6jMwIlVXyBQ677RUlND5SBSeQe6HROxOEjKonwhfaE5ZEV5sUe3gMoQjMCJ0Ta20dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
	b=CZtC14rqULER/zbXIaYTtJYSOi0iEWrTcwFOewcKCm70v29B3lj6D36Dq4MAJHBACt67
	 j5EJDuk9SZsMBxL8eaIEqb0f1TxWNId3RAe+QTUH4Tui8ie/yB0ZQYM0pQ39mVTsKY02c
	 W8Y1iSIx31ByTQYDjQZU34HdsOT9rWSQBNPiaS+dQU12ycdl9sZMDTD73XxCtHonfbw75
	 V95hhLUwin3aqab+7cy0ht+U+D3ONnzKS2zJhnQzjRwv0DeVAiCbg26xLCNCrH8m+bhsd
	 xmEvTaKaAD1MsRbH+K+62RJzzPMl7NVi6uvDxNmMXbvwo4gyJDmOFthuU8vD6mWA8rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1Ozfe9g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jf6j38mW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BBB606A329
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BBB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1Ozfe9g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jf6j38mW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKad1406945
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:41:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=y1v5t/Qc0UqSGA/siIaJ6KBf
	aS0NBfEAKtL7001KKPM=; b=e1Ozfe9gVoOe14IZC1AjmIVc5oYnsx3AQ5xb/RY7
	4/X9Jj2XhIxeO0I03FxQxULB7kCkPZo+F+unylcslqRM8xWg0HfJigxI3SPfM1cD
	hMQ8gxYc+VMlanqOwglOWzOWLwpa5Gd+K0Zf8AJdj4oQyGtZaVSNHrZRe24lCHrV
	w3gR2IZIStSNRBXgM4vSiPILxfi10Anvb4uAIM1YPtJUmRQykQquwBYy1xo3ZBDJ
	ZuNJj/rXm2yFV2ih8mRk7tPYjXHWmToCgeYLbHOzhRhGdHke/dMj+LNOwfcbuRf3
	dlK+ZRZZ5BEwBY5sKejKbgVsdjFXAwjvJDRjvapyd9rnlw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bce0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:41:04 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so170124241.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360063; x=1797964863; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
        b=Jf6j38mWpzQpwfDsacTsNHOWftqX9KFbtygintvjRtTC5sRhRSy1BBHe5EijhMkzG4
         0xKa68RoJy5Re5y60ToUhu06AkW9Jfa5MKjin9aktKs6OAzFY3fTto+Ic7e++GaoYQ/5
         2CxYGD+v2oV/t4F8zwHgyE/z/JffJQJ5l1piJtUWY2+pd7pUplIvTlKy5qx9vAcg/iBz
         swnXiDVCD1Jvl2Dq8bLKsRJLTUbSFjUBitZe2OvGlOKxJky/q/zDFWiZ8dZ8RHTOP/B8
         XjijjLfrkuxbsHwOXWOfTxYVH/RWALkxiLAPo3wUIufOLuWa/+X4U9+33pr7ZmpRPOCF
         eudw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360063; x=1797964863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
        b=CmFvD+rOFjaxAp4lqS2hFRCqsqPmC5sQmlDDjP++HovyZXw5ilXKB3Vb8WN2URmw1b
         QGwTybyee3LWJbH7IBxfKeJvVbU0CCu4zxeWHn4pWRB/+RHiFku4ZLIGCxXGnrmAfL2B
         c9o9bFZmkIgHhfb+S5yCMiDHzr0swVbKRGqL6DmFlsjwQTKHo3SRcCaEbuWQ3YGIXw5I
         JulItyYWAqAp95R+NCCigM6ZyCpOjsmvsLHrzCsvyYZel/BhhvATj9q8bGUTEH3ps53q
         7UlWF6Xh+AyjcH60o49FML5OLjnWuEGJPIyJJPczJx3j9C/9zNu39YqdwkIMEC15lOkE
         ++FA==
X-Forwarded-Encrypted: i=1; AL+hErE9dcjSMfBhMoQaRnijpNR2TMTMRlPNls9pBupQXCdoFHQ97Fih4T+bMgkJ7NQ5ov6wx7M/GSl1dtI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrO1UVYgcuXYybyOmOLGWMgqvduXo7oXQi0q87yhzj1YzrRe+4
	+iWLSaSL+f6WJivM51Imh4KkF0ZQBx4lmRReQOSzv0/iS2bqnXrqXwj24jJKFC3vj7beUXSRefI
	skPgGzl2OBrSPtTqjuTj68IUufQUGUSSsoDBKYM+NrqjlBVnlkvWq7RF2mK8Z8uo=
X-Gm-Gg: AZFdTZfJGo+eTYevmUIX6WIVoRg7f+Cp7G6rc9L2uHrpMR7Srht4vKvXFKT+BmaVSO0
	BuTx+MqRJMKwvjukx23ISANSLv3mWa2qwxFCcKNNGzH3RviJejSuFXwL3bRj4VCELhru5mN/My9
	RyT6AN+jpUdLjNvU/dEPNnuF/1QSNt1RbMuJBrBs6uv2tICWHZ/flrde8uxmToB9h8UphlyBFcO
	vURnqHZ49Uw/QDKDXsC3GncM7VkArNn7aQQCCo8ysvewAlXb9yftBC3kMX9z+hclQfEfC3N4Yy1
	Je8PWQ+djiiVl0pZhpatL4E6dTFW+woySNow8bdcVnQ7YZd7Gu50oWlOpCv7kg0RcMbjOG5Dyjl
	RFfZIdohfOd+6PMG4SbBTdLf+ZS/bjIhv7xBxtKusy3BZuPviCh30tiTkBNmrcavghoIrURtMlo
	7vZqsx7yX6mOs5C/+1eQ2dy5Y+IdRW/NwlcKOXrlBbM9umccpevXabroqyxnThVqoqUfHlzEdr
X-Received: by 2002:a67:e70d:0:b0:7db:32a8:63bc with SMTP id ada2fe7eead31-7dbcfe53452mr307891137.3.1797360063283;
        Tue, 15 Dec 2026 10:41:03 -0800 (PST)
X-Received: by 2002:a67:e70d:0:b0:7db:32a8:63bc with SMTP id ada2fe7eead31-7dbcfe53452mr307881137.3.1797360062738;
        Tue, 15 Dec 2026 10:41:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c80bsm646737e87.57.2026.12.15.10.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:41:01 -0800 (PST)
Date: Tue, 15 Dec 2026 20:40:59 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 03/10] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
Message-ID: <2ruutrmjmwqnc6rau4wkyaocynro4kp4xfzaf3kwgj2psturz7@46ncjpnfxql3>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-3-e5f93ea76ffa@oss.qualcomm.com>
 <23470e04-eea2-413d-b055-7451fdfa65e9@oss.qualcomm.com>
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
In-Reply-To: <23470e04-eea2-413d-b055-7451fdfa65e9@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXxy2QIdA6YTy7
 EW0z2O9JEdnxGj9ShKO5ap7Hjq9y7t27qqqJoTjf3nIQZrTPR9yUuZBVfqZNkAoq0ZkXWpbo+w/
 +VtguJSu67umJgb7yk0zYHxlXlq2ULP38c2IgRM+KegZSPTHkpc8KUuUBkU2Pu+EoFkA28c/uX3
 vh0+k1WbibZTOh3x+Tjh/eL5wNbuPKQg8sKEa3+E30cw4P9ihT4jZbWxDncOHuHkG1kH/BApAzi
 3pquHoQ7yKLSvH6WnQCibeF78WBh3r6NmzCdt/XjXWrSpPG/SJ2zkAIFSbz6KCmevfQlM4agRzC
 46MQztbSggLmxJFUafUEai7HQY+TKyzCwybCyplRiBKykYvaA/o8bdx1agNgZW5hbNZPYcLEgoT
 RiWztu9DRqpR3oyGH9NTEhb3zfUL0LSRZ7cP5vW5GDIhoium5jaRzei9Ad47Dh8sirBwGjDzCxe
 Y5XdQ8R5NE9CWeMxXsg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2189c0 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=6nj3s22b6mMzZfExMwUA:9 a=CjuIK1q_8ugA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX3fTVGMV0sLrt
 KtzhMHGmy0U467zsExlItoVYPUf6fXcx8vOcTaUB7DBrjAEI3V4ciCuqLrAzwLe0czonKRVP6Xy
 Xw0THo4vJm8zJgvRcB98c2w5S8yJQcY=
X-Proofpoint-ORIG-GUID: K9hp_ATzuLvzFvxWztCBTwK07UjUGxkF
X-Proofpoint-GUID: K9hp_ATzuLvzFvxWztCBTwK07UjUGxkF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:55:06AM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > With the cal_sleep (32 kHz IO calibration sleep) clock running, the
> > HSIC PHY engages its sleep calibration: the strobe/data pad
> > calibration converges to different values than with the active
> > calibration alone, HSIC_CFG reports the sleep calibration state, and
> > the port no longer detects a device connect - an onboard HSIC hub
> > signalling its attach after reset is never seen (observed on the
> > APQ8074 Dragonboard against its USB4604 hub, by comparing the ULPI
> > register state against the vendor kernel, which never enables this
> > clock: with cal_sleep enabled ULPI HSIC_CFG reads 0xab and the pad
> > registers 0x0f/0x0d, without it 0xa9 and 0x10/0x10, matching the
> > working vendor configuration).
> > 
> > Stop requesting and enabling the cal_sleep clock.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> it seems to be used by the slightly different xhci-hsic driver for 8084 

Yes, the 8084 xhci-msm-hsic driver enables its phy_sleep_clk, but that's
a different (DWC3/xHCI) controller and PHY, not handled by this driver.
The msm8974 vendor kernels (ehci-msm-hsic in 3.4 and 3.10) never enable
the cal_sleep clock, and the HSIC connect doesn't work with it running.

> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

-- 
With best wishes
Dmitry
