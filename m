Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040567;
	b=gX9Po/gjzg7u+JyJWXiD+INETgYCopE/nyQ5QRm4O9Gu138Y+9NPHI0qGbVuQacciwUT
	 v8L1BOSBnudijNkC5hkeY67CkB9p15IeGTahDuWKJL43CEHg0JizSPyCeq0RfkW9LPMvl
	 h5Ugcp9pQveunRGyqeYUSjNpiGIuNwGLjGy/3HmG0eJPe/8VQRU7A3MlfiqJ9AwKCKtuW
	 jVWSoO5rar+3XI8mH4IscrvDnJ3AuHiZfaUcB4Unjwd2Jddu+dFJY4jyOJBroDMndmCLh
	 0k8qmiUiyAvIV7a2izoIdJ9HF5Fy6W0eCQ7dazo8mk3OonsIl0mribjHLKIZs2SWZKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
	b=PfSbTS2QbbTithHqhZ5/BxBgplGUMSnV4gTwAjRmSwMMg1PLFRkmflv1D7AXwlAkadHi
	 VU7nakCl439czkpxsoxE7HDHSG2z89uXUX3Sl/Of6ONPoFcsWP8y/m5gln5Y7yJ0OqdO7
	 npIv4IbHIe1zVMWcYVrHMmV+z8U2EdcqpTInpqzulsJk+TYocws8ViOYIothB5JXWCG7c
	 IC5F1H2JUTqqVWDgweclPjawr70DOTQV3x8kKIN8YSVf1/mIHOlf8SOada/Pzjg/j1ZLW
	 pBj1rmCP8hnCrACPhyEPDOQ5YkzJFGnsC8efhp0myTsAYK+Uuo7+qW7O6lUpjC7qPJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPDyInTz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i/V945G8";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C073606A68A
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 12:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C073606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPDyInTz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i/V945G8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UvQP576154
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 12:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=; b=PPDyInTzZ4KYpsd3
	9wrCDfJP8cbV1IUtXe07gMv5Wti3lLnNqbj7Lu2bM0koYFqjWtLW+SJdwOMhVDwY
	3nRCPGqaoYYemLeNtfQL2PMWT6oFWeJS/wxhOVC114tqiCIBfo7GE+m9yRB16Fye
	wsteg3VuERvekXWfsCavq2s2OrmP3xOKWUngnfM5n04Fm2T6/u4mufyPSKPY7LhW
	Jz67k0U2YXGydJ0gdcFNuOE8RAyJxWMA8fQkz68f3zOvmhF7b0OrFBlhrWmIrwD9
	qN/HYPAb81XYPkOJ0lqGsNh3YacVuNKNxJ/aKR7Pvz/0XmcaTYRMnXPSq8xYonna
	iKpjhg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrh5p2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 12:09:26 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-945e8a244bfso103167185a.3
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 04:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040565; x=1796645365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=i/V945G8h92Xrs8la0WQEfRZCYlqa39ihkdG4cOu6LNggfjGwBxVWqZo+BGp3GiLfg
         K0ImPEDfNLo3rezg5EGdO1c3Y7ohEWd4uziD5DMA8zsFM+MlDeCwE1/cT94CQ2rOV/tW
         gjVpSPTKDgio6gOO9aQrWepyQqcDl+cllxJXJSsM40Rk/8f6da8n9GmmM4ecTEDTgOBY
         Rb3eozhGnBkFNHEmIZ5x6s/kN1MChBK8juRG0k78lgg5c+Ake2fAKHeHI9aNbrqJ0ATt
         TUpZBcz3YDm6UYeznY9+GMdX/Xp91N5reR3NFcI9wCEg+wGA+7MNxCcrZjDQZBcFl8JE
         7Oow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040565; x=1796645365;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=o/eE3MpEJHvUPeeTiqHKmvh7P9MXr2lB+Rj/xgbW2mO3ylXWAZyq4y4R1bLXKlnTN2
         it5Dg9tdW98KrrdNueTDYED33hiX0bB7EMOv6FZbatZmA/uLFLLXBdaGygCYR54ENZQd
         WHqcLSj8JZeJ3xvxOz8kLwD9FdYmb4OrTAXEXUgLB89il76Uu3fJhN1kBD6X4zAz5ZHL
         Eb3Q0TOpssSu/6pRrfl4wnOe8xqySCjgsrcjeczKbeV7YI4w0Ojc///YKbnvqeeXGGcl
         /qLjakyzfUrngFuH/KS4rZLj1fXk9Ls6dIrW0UkYRfaI9l9N7VeBal2KP9GOBwHMCMK/
         zeGg==
X-Forwarded-Encrypted: i=1; AL+hErH8G6nGEZ7K1PM3/I8wXnhuQCbEPdakX2LKWK4k1SY74U4JybjJYUHXHbB5MhvAhki+t9YfLYo1eBk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XDe7AaQbvIHw++PjSABPSTxv8qIpN8lDK/6wGK2LiX7YTTuMH
	2+ou4GsDRDeXQ2KRR1g5UtQDiW8GNDj/XFFzoYYhpUp7esW2zZzZvaEZEgo6NSurNBTppcUrkxY
	Ug60qTGdeA5QoaxujL2qWESYcyTpn9VZA/6ucFG+zJaBKh5RyQgcQPXooFxPtLdg=
X-Gm-Gg: AZFdTZdl9I2V0HShcP/Ww/xvjjJzE7ti54OCqR/8OKCmOaIVqcoqA71vrJiIrbfH/5D
	0jor0AiFCD6qbJcdnIczdITe/wipmW4mLiDBCnPINivX5N9aPT04/hOlk9cwsRFiMkKcPG/IlR2
	1WGsIQOFxdrZLsZhomulSXZaqLbwCtZGz/2+/ZT9UCrry7z33wLWpRrLJmrluHO5M7VZZFTDDL5
	vItMBxL2jABtqWh6wLDsfs4MxrDplfAnJ2cQEG7GPv9X6J9IydbjMFhYLh7CMQ654wPdqsOr2tp
	AE2v4xxemXazNkf7Zv5ioNDA8V/Vp5v4EwiKvfCgbmAl42UC5cwhfvjnGWfn1GMl08VT68CWVoi
	1N73M+mHwfmMMDEmxPTx40vxvgH5RRItXoxlezd9TKJKhoiN5U+7cD3FCSkSaMFf/7b3V6fE=
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534606085a.3.1796040565361;
        Mon, 30 Nov 2026 04:09:25 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534597585a.3.1796040564784;
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfeda1sm1206494866b.6.2026.11.30.04.09.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Message-ID: <34fd1f24-0bc8-4b72-9544-ec4d74312232@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:09:20 +0100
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
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com>
 <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com>
 <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com>
 <20261127231445.3623202-1-lightofmysoul@gmail.com>
 <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
 <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX4NYib1U7ZHGp
 RoRGWVDFIIFZQjRLp0ruTGdqGIHzh/fgfQUoyqdTzWV9mZVqsc2li80gRwxV8xCPFXqj1I4cTge
 YzS78iUs3vH0HrY/1oiMRYU50aU79jmRYB2XFKYMrimtyMDJ8YDwIS++H8UGxpJgbNRSouMVyOM
 qNjYtSpmNWKfNYGLmgfpA1LqIWNeabj2QsoeYsSlWejGPt9lEqTkFyYnG54ZaroAveXlbKUfcsj
 tbOoEVJd7gwcpzJqYc7Cc5/n3LcAPKyuF925vYoB1PYeVVK9bxMnGtmtENyMMeigs96+gVe2lAs
 L3hBG6M+iXjYyWnYaZs2nWy7ynQaQKbltQtEBVG1RdjaSW+eOYXhW2GE7c5+roJJ0mPyqsvCQOw
 9fL1+wjOy7Ii8pDJ1qYn11h7lc7RrYCyDv8w7whkaXHFoc7FjrWzhw96HVrRuhs+M30a0dHF6oV
 KIsbiH2tlW2I81REgaw==
X-Proofpoint-ORIG-GUID: h4kAqB2jOhjSDA-JbSrVug7KGSTS9H7z
X-Proofpoint-GUID: h4kAqB2jOhjSDA-JbSrVug7KGSTS9H7z
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d6776 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=jk2iGotJ2Xi8wipvegsA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX+BcE3IRPtNw5
 THqPP4sMXR1OABhN1Yp+J9EVI+y3Qlm06tWTDtva60ZHL4LftCN9q2Bx12GFbn8tnPP2gGJDCya
 g1svEwCOeoC91ckvJXZh1pRtfKNZ/zw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300048

On 11/30/26 11:37 AM, Stanislav Aleksandrov wrote:
> On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
>> Do we know if all of these revisions shipped in production?
> 
> 1. The vendor firmware has r00-r22 and r25 devicetree overlays.
>    The bootloader selects the highest one that is not above
>    the board id.
> 2. My headset was bought very early. Its board id is 24, so r22 is
>    selected.
> 3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
>    about half a year after the headset release.
> 
> So, I assume that only two versions of the headset were sold: the
> initial one with the Sony panels (rev22 overlay) and rev25 with the
> Samsung panels. I do not have a rev25 headset to confirm it.

OK then it indeed sounds like we should support both. Let's
split it up.

Konrad
