Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342709;
	b=n0u2QWzDOpQyyWjVHSxlVCuAM1RZ+kiR2Qh3D0MkonWfuCKPSz3x3UdpiiOOrzq1zm79
	 rXCP1+vI6n8acYJOrcr82AOlEXRRCGFK/Mv5p0HXUr0jyduwq8aY47G6EivQgtVEGhBxS
	 sYdq2LhsuDWMbkxPfDWavaNmhdG4E15czBlneRl8I4NGe1kHdjSNJV4MCC2dLyc8ai294
	 1Kz8edntlPboqyjsrdeOreHAYYRDC5P7ao9nipjlxhizBzLLGu+3d6JKRRoc/5N+0bSni
	 77T9lUeGE5z3PRfun51hQuuf3T6sXDhcHx0KU6EwD90AvgZEWU4WyKF80so5DvEv/Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PBtMq4iJ9XewBTk3XMyQGKh2YcsJ9SfEuQ3hbhhh4YY=;
	b=NkOnuJJreMhq7HRe8/xusq4pDqfqj+zsyPiMqQX8TuQtys2NAxzdhM4N/oXB675Lrh4e
	 7RoLxO5mibFspHpzn9vk2h2KH5XBjiO1Q3ym18ZjQFYh2O+ZJtfJnhuOGK3zErmik5GEV
	 AJxYtm6ZhxxxbLjInSNwRg05vczFLPqGatSCiAxLmT1LZ90PQ2IzWg2n2vsJmATSVYRRL
	 RVCfqriusw+hWxFv8VmTG+IFp3VNysWDrjGWcIevwHzcZxyMfmFrasqjJ6uQpGAYNUjAz
	 xaJ9TGLWPoA3wFWYRv5mMHEWW8EsJEeeGT5VNaX91iRCxHq0yNdw9B/75yQmKvH+KnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LKv4QCsF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuJ0odWB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A5F606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LKv4QCsF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuJ0odWB
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1S8Y065245
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PBtMq4iJ9XewBTk3XMyQGKh2YcsJ9SfEuQ3hbhhh4YY=; b=LKv4QCsF1A+HkX3p
	nimTGq7FyOf3EWzwhqmfc+hoLyuq1l4fUJsMmwiIyPontWOLnVTKzRoUN9QM3sGA
	HHnanhK7d0b0PaqxmFDRfIgij57TrCslfZeZeUwbAS0AEMqb3OrRQn5/50d93VYU
	2tnI/4CO4AzngCjEpnA5mhBNVm1yuwdbqXxvaL7Lipfh42DTD+T3wNBBDD49DaTe
	Alo/4TV6nh1s1exoV6wjJ9vOUlymP44bxAwBY7UdkcR26Acb6nOY/zdQEHKyOtYU
	R2BY67NZpqZ9kScQ01fDarVNCSdb5dTchzYdqWXb31g2PiZVG7ehw1ht+DWOlC5t
	Pb0NNg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52k5e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:51:47 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so30059e0c.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 05:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342707; x=1797947507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PBtMq4iJ9XewBTk3XMyQGKh2YcsJ9SfEuQ3hbhhh4YY=;
        b=YuJ0odWB2Og59S6JwQjvqpFp+kX2B8eYs9yrTZ5WnZDmydVfUmJYGBIvaVHgNBCAUY
         0yCabKLTb0/MfVPkmC7zBpvJqx41dKJBHFp5CQ89xl1CC2K43z6i8PgK5x8iXxLoqeF0
         shSOsrePCXjWDXIrDq938AXOGq+QXUzxqlPyMZUMRoi7l6Bz32jYZSp8HtpeEtobVy3n
         1q1W/rKNYAJfx+/aUs8X2pS19YYVBXqZe4RXDQ9cxbH/xPWxxcSzBFRRjia76gcjkKPX
         5MzxAJQKsO7RYp3xWkM6hqqFqug7NMxk9SfSWj7I6SS3ITkodeG0uPBCgnQF8gYBIPYZ
         XCaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342707; x=1797947507;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PBtMq4iJ9XewBTk3XMyQGKh2YcsJ9SfEuQ3hbhhh4YY=;
        b=E0DNgaEv0sZ0tq9DwiaydWYm8//nrZGH0gSC306ZpiioJvEUAE6l5S2CZXbkqK+cff
         2qOeFgXkWnFBpXIrQnwVCk2eMXyjuhKtLoz9pMJmHogJLtbgEgQ8ibZUmfn67pbJMbyK
         YoIbYi3N/r2iNNbUJQJitV0DGNcoQl5F4qmCDz4gVOoHMBvF4oZfUGu6fLmjo6Z7SxCk
         9EMcvYDRzUt3M5SSUZuPTd7rZvD0W9NugDfBprTunjPJrfYRvAFiqMoI8gggjtTIXkmv
         BEyKO4HRvV0MZ7LG0PdLKNIcEAnjaea7dBnDuwBBLQAh9lKdnAml5qJqSxjsgnhpJWru
         R5bg==
X-Forwarded-Encrypted: i=1; AL+hErFCEtYTbwugqNMt6zt8mfno6n0ABAsscX3PVBCuCAll3+D5RNmLOIIRBt9fQ4DVVTQQwA6SBIlpWAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNBMv7u+eDJeux/xki8YhRapCkgZBlAC7CIBWsuy5E/78dM0rk
	of/pXe/UjZXstgv1UXXtPPo4O0Y9zg7XN5YZSYZUDSWneu5kzpim75P4LA1WT5HJQjzmaYLoHmv
	ggRk826XVFw+sIEKURcFYGzQPLZ1Fqs6AxnGEClAhP11TftCUBs+cMC2Ps2wvRtU=
X-Gm-Gg: AZFdTZeUKp9U01vf0SkVnCP87KzwZ4JksJETiWgDEg3HHGik5VUpcrMP1AeW6NuyUYZ
	BvkOoA2bC9GHJuJ0/kvQZfxvplmxGILV9qJ9RtlThV3nW3mwtzEDyHXir2f+fyiELfeEP1MG2rt
	i5crgGmfEyO+iG1unoD0GfMjG2BTdC2sgeQS+I0fs5t56AQdd9IOHpLO2hdy+NWtNS/Y0CtMff2
	Eji1KuzCo2jWA5wAC2vEjuONG7TWTXcXnVjiYkive9Yq6j7sBqva7iceI22qj+krIFOGwbqQ41o
	mZ0Vn1vv2a1zRLIwmt6qxb2D1YCbATbCpVC0FTrn710Zxha6i3DhUDdQJkPVZmBGglox5pTibN9
	ZDE0B+epOzTgGFph7UA074gcRWckllGlz+ibiPq9Wb6VA1y4b22jooJB6XW9iPkRlOVNx4o0=
X-Received: by 2002:a05:6102:1906:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7dbbeecc072mr714652137.0.1797342706740;
        Tue, 15 Dec 2026 05:51:46 -0800 (PST)
X-Received: by 2002:a05:6102:1906:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7dbbeecc072mr714645137.0.1797342706271;
        Tue, 15 Dec 2026 05:51:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm718110a12.21.2026.12.15.05.51.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
Message-ID: <b16bb026-036d-47f3-916d-7c2112f3ff00@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:51:43 +0100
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
Subject: Re: [PATCH v2 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY
 for each PD session
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
 <bd6a7fd9755e6d0e9cd34bed8944151695f8f83e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <bd6a7fd9755e6d0e9cd34bed8944151695f8f83e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2145f3 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=O0Vpgy56SDt18NSZ-wYA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXwFZiV/aDcXab
 64bpl9ce0/pDrj0myGWcHmmaUTSs9Ne7hCVaUTIPmoz9tBuRFkkLS+XE3/mIxde8UAaHvz5rjOO
 5JsTyXBQcfGQFh/hl7ZElTYvrABht9eHImFFwEMFghWR02Ln+lUlSxPVO5di+frCYr/hkWwUEkg
 UjuLunYXOqzvOyxm4jXzJpG7u/zMpIF46pXHNzSBNIix4gM+yZy6dCcuorfSAhJ62nMAWMik0HZ
 HhkixKeS+fE3z/epRP/vllDDGqSimFqSqyWdYa3wk0eS7Eb5TbehYWR3gUN3MMv78Cuk2UK8d4X
 hg726OV1daBxvxjDz1ijXjlk5BrD1/ij1XyqvQehrwQ+ishmGgMOQt7lMQ+c563WVjnbsA6fT6U
 5Ywj9tp5uDix6fqRnh4keaHrs71dzjQlRHAfSIyXRoMJi36pqq4jEPpc3hL8Nie3uYaCjCW0yJr
 zI/SvLWD3cmgT/MaRtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2bIF0oUTjs7x
 F+6hQxDDPIiiDdVadS0GtjqnUKvUa2aXJ+Gbdp73Zs7XLQKkL/Vzcj9RAdyNZfX0yMKNCPpo6dM
 BkmEtbtMio84TbVMwrHKKhUIZbLUAdo=
X-Proofpoint-ORIG-GUID: zFv8k0k_hPjYeZ5ctKgaApU645WDOggN
X-Proofpoint-GUID: zFv8k0k_hPjYeZ5ctKgaApU645WDOggN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

On 12/12/26 12:19 PM, Vladislav Poplavskiy wrote:
> The PD PHY is enabled once, in qcom_pmic_typec_pdphy_start(), and is
> never reset for a new PD session. After a Hard Reset that follows an
> unanswered Soft_Reset, the PHY on PM8150B receives nothing: no msg-rx and
> no msg-rx-discarded interrupt while the source re-sends
> Source_Capabilities, so the next Hard Reset fails as well and the port
> stays at 5V.
> 
> The downstream driver re-initialises the PHY at every attach
> (pd_phy_open() from usbpd_startup_common()). Do the same when TCPM turns
> RX on after it was off, which it does at attach and after a Hard Reset.
> TCPM also re-enables RX within a live session, for instance after
> accepting a Soft_Reset; track the RX state, so that does not reset the
> PHY. Keep the PHY interrupts disabled and the Hard Reset work flushed
> across the reset, and hand the RX buffer back before the interrupts are,
> as pd_phy_open() does.
> 
> With this the same sequence negotiates 9V after the first Hard Reset
> (Xiaomi Pad 6, Apple 30W adapter).
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---

Sashiko has some concerns

Konrad
