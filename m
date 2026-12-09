Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811658;
	b=LHvJfYuIDQnBPVqohOBJYXp6EFmW7sN93HF+0Vs8b7iN6GnnG9iM5YE5xkAKkFqiffio
	 +DmMnntg7VgfzeBOs+feT7PFjCyYnAPZeOP9mcZIQx6tWl7F0Q5kCaVQ8Aw2rfHP9PsIr
	 mxEVyIPgCPwlubOmSJrWxbPCFoPIuIp8G7dqQcS6m5/oO+q3yWmafSjWUm17lDVEa29Gd
	 XRJXm+TAVboSuLl1XMdh/uPFrCwgcL1FdxAr5RxJt6o53eInvW1oNSWL/phLSQmTvmv1E
	 BtWwU2Vc9gtE2bZQPdmfOAPRGq1QXNVgyPDaOoazNwJRQkKSAvOoyoK35DQ3/hvdMWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
	b=PY6j0R/RkcR6M01gdLJ14YMwIOqO3g7aBtp099MqDImGBybSbk1flM+c7UgpnTaB4Spn
	 DZeR0C7nm54sIMH2IEGYw12Jr7iOu5EacPFIi6MRSMRJsJeGfUMcrNpt90Y74bV69v5Wl
	 nMwV6x9A3x5q5nsWzINsxdVet669/pTftQChNhrrKIspgmVeOrTvnM9k4zYzB1d7fB+7e
	 hg3wdlAnudFukum6OaSjp3Goi0UlbuQWDT/nhAvaCLeMSO2tHev2AWVoYvY7Dhn5fp90Q
	 mUgU9fd8edtHltg/Y07aXYRRvGgb7Gi2/An4jc7FflZxzZ2BwcFHxEF0oKJt6ZQRi0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D3PFeK8e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IB8Ja+9G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2139606A334
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 10:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2139606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D3PFeK8e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IB8Ja+9G
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a6rS030985
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 10:20:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=; b=D3PFeK8eLHm0d8T4
	6OpQ2cZ/zigaM/OOboyrXvMD4q/IMRFi61rmRoYL8s1/7/FmYQZyhXux+rly1gJe
	YKvwsAQa+kl5myhqu/Bzu3UOx8pofkPRDYB9iJL1L2vaw4BqCyRR9ojJGiGiPg7J
	cIHBMZNvXLwZi+YVmUBMGoKwyUyLrtpHWY4Y5DwrLDLQOK5UHmuN4bqnR4umTsZt
	ihFPg0VRy4OwSCS7Q7H4uy0zRv3bLQgERM4wIlw2nObcgftoeA8jBQtT/pxukl/N
	EXYoSrUXbn1/m3cCxglMx4YuwAFgxVOpqOL46MokBaBqeRuGlO64+qYIYA0GTIf5
	Nux+cA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3639-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 10:20:57 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1563961cf.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 02:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811656; x=1797416456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
        b=IB8Ja+9GZvA1J/50xouqTin1/djaP6/vgdQzxYBDvRUhY9ogBaeItuZoq86N+yLaKk
         95+KbqSUG8RCtN2MnhaLPSRU/JpS88E5B6Nssv0spya29oYRDUH3HquNt6/45giBjVHe
         Zle/HXyjbiP+cNY5IJlBZ3sCtJ9gnNOXP9MFsZhl5KmbUNgkRnppv6yanMDB1oa2ovkr
         3NY+5C9casbx/6KSlRb7osYbCXbzbahuSSK2jWnwWAB5a9pb+Ex2eO7vlgAhE2Zu7KXd
         6feItoh/6NufhejGxb5K0U9kTFN7wdClCD4TTFh/Rnt0RfBm5y5ubMjdI3+bIkfqpymU
         Ro9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811656; x=1797416456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
        b=CITV/ABtxkvbykLyUwRkGIkYk8HwJKmGsHAIv0OR/3WJfgoZTnJTsG/msr5HS58ND4
         K+l1KVfKuDU/U6oKPl1GYpq36r9J46X6GRJBV0zMbPXWskttCalJqM75SvoTdhP0qLwZ
         vQ/cDAzKld8pMpMpXbm3mUA0D2jt3HNTDZ8GxQSZVL2ydJj/tKG3xyLATtn47f090G5k
         07/hf2bTpfb04J0wXCWkfpQCXmYSJN9dQwrnOIqK1mxY1wtdMPmFZ9Ghx/V/a1kMtZm8
         IYufxUcksaKO+E/e8tCceSRZPZk+2WpoFWDwXbYpVhylyWkpS0FH/w6897lf6/xhE2DZ
         me/Q==
X-Forwarded-Encrypted: i=1; AL+hErFzKf/Qm73vCF6uPtXw6tZNJO2a//HmjkAoOvRiX9IGEr9OjsalzPCd7UWjlDRsZdtvuJBNJf5y20g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nhVSM6dCkC/qN3OCIwTRgqIw0GPHbd8xeQ5Gc0MWGgiBZA9Ih
	Ffh/CwKJh60Jhr95qFufk0N0xMYiDuPyI8/07XP6hmJ0TFMqhHyMiP47NqRkiRAbxs5LxpQbXm8
	NwjN0fErJjXZPfdqtALYlTvTFS9bZZZNGEHxTADNvy13LAJAEF2I2GHvpe/E50nNLyCE5yDk=
X-Gm-Gg: AZFdTZdajzVRCxxE3nkLPZbujxUXkZ569hCpjFX3xZyQt4CBIyxayhFNxcvrhLuK+kx
	cGHKjL0feHBTU5IY+6zHno39E+aV6XSvnct9QlTww5Jcnc5cx/cwsAP0wOEvjZKdyVreSCXft5j
	l74W+XtAKShfb7auAbZqM6ZoxIJLj+CIM7Qdg3KH95RBIUrcyr9f+yhn5hJ0R1tHEmIBEb7a8ON
	rDNMQ1Gxfhl7VufXOAV+5GXuHxQ17LQEKx18yO0oKuh3y9KKUV8zBybYg6HmW5EBDlyy1l/qpUs
	6/F2+VPiyQlCvHzy20RCMrl7PnZj/afNbgYXjCZpE2vcRd8VClo1RcDBLVeL2JRyaUHYtZala/U
	XsdAUTfmtsAplPTJ8jkyZntkRvMiox8Xl5713Y+hDatlJ+RZLvKQ98qdZufAnYyQkpNWPtA==
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr8708741cf.5.1796811656011;
        Wed, 09 Dec 2026 02:20:56 -0800 (PST)
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr8708471cf.5.1796811655636;
        Wed, 09 Dec 2026 02:20:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798321bsm67901166b.2.2026.12.09.02.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:20:54 -0800 (PST)
Message-ID: <d05c2aa8-4a3a-4b3a-a50b-ecb6c807fedf@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:20:52 +0100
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
Subject: Re: [PATCH v11 2/5] usb: misc: qcom_eud: add per-path role switch
 support
To: Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
 <20261207044129.1730979-3-elson.serrao@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207044129.1730979-3-elson.serrao@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 20_gTxaJ34ZiCf4uge1XIS78F4HgUPF5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfXz3f975VemUR0
 qjHxv5GL3Kzz1M2rP0DQA6D5Cy0JnRd9fdovlno/2OkrJexPpXhEHoSalgyXRAMfpupw470KqKv
 yOXaXlOBLKaxe6Ge6bdLfrFfBm/l+a5tz3hbmA3QKXUNL1PRnwSTQ9E+GzDoWnejLtzYrfqQpYI
 jRoFg92ud56Decfzld0T0/3sBLRlEfYQLW1CvAvSjv3TwbNxnwpc56nTx/hshRmT2gvqEI7AD4C
 KWad0OeB7T8EMqQPqqkjIeaWaSttZXfzuTnzOc/4XpC0VLGO69Jq7bchGfVbNnLOpeTj7rlHa9x
 pMXGSHo8h0UEiFbHefwZzT6R7MUa41PWhfh4ME8BRwBEVEAx7SFq7WfULucJY0+XjBhf7ClJuj9
 K2CuQyIYhKRbfRo7V17smqnGPngJnSp5uo6nGzvEdFLt2rr4Z4L2fOS5Sb5srLOWNnJ18VcKM7i
 CQwc+tOIojDzYlnVtpQ==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b192b89 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MMmcJe5R2ypCNwiyceQA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 20_gTxaJ34ZiCf4uge1XIS78F4HgUPF5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX8pcCPdZiFlFJ
 i9GmmoHnMMiD5UOC8t9mDy7T2xlBqJYxFb4ry25NJdlz2R1Hx2LkfAMY5+2ESuoUAXihd0FHRd5
 H2iVDrhjvEjrS83Xos53kU/ABCiHYp8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038

On 12/7/26 5:41 AM, Elson Serrao wrote:
> The EUD hardware can support multiple High-Speed USB paths, each connected
> to different USB controllers. The current implementation uses a single
> chip-level role switch, which cannot properly handle multi-path
> configurations where each path needs independent role management. Since
> EUD is physically present between the USB connector and the controller,
> it should also relay the role change requests from the connector.
> 
> Restructure the driver to support per-path role switches and remove the
> chip-level role switch. Additionally, as EUD need not modify the USB
> role upon enabling, remove the unnecessary role switch call from
> enable_eud().
> 
> Reviewed-by: Peter Chen <peter.chen@kernel.org>
> Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
