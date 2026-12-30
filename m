Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622123;
	b=d23SrDpjW+j0S91ezwWIiDI07rj7EGailmgoP/hlsMr7oplI36nzNpEnBXv9NTPxfdxA
	 phy39qljxQyYLTyY+Z4eBPUljbnYXt3u9x2dHAGv9KkaiPILrlYSmkx+RJY/kaqvBJPGj
	 NG+E4qrqVMCCRkfqBxRK9VRfi+czHclqIi4sAjVdmZRNtR7BeJ/fiLDhWny8tRqLJfg7I
	 GowqnA/grhSSxXS7GzAlXAQWG+Ig7UDPfjwKuMZSw3dVK01E5f9MfBcSiFpvWXHgl4rJO
	 cNxs+3ccWERz+63JT+CFwXPeqbesooxKPJceAqpdg7sBXT/M6lrVeQlhcKJ0tslAhdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
	b=HP23R2fDg38DxnakU9I7QUUXpCSJZVUpc/HrZyHXCWow5Mg0rnAIDv82tRbe1MgcG9CI
	 pRs23VoehXdbAy6e/101R3kvnI2/McfIqV85fZ9uoeYCM69h5MlKVz9DAxY/Z3+6Sewj+
	 B8UmXAc9K/Ck0enNOLWI6zwQrqBVlgAduYSrJo91SJ+FpVMfxwR5k/KDuZ4FluJCUQAUn
	 DhOZYZhjLMrg9PO4uc8y1kEwLuKbzTguC4Bu32HPPUYYNT1E9isjRKV4w2pbMHKJ4fZnx
	 9DmBc9cRdjbkCJxF+c6etyKBuhvOT0jdMfQq+hX1Zsvb1KHTunRprI5xCpVza77TesQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JY7D2Tdl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIzvzV0G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFCA606A6BB
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AFCA606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JY7D2Tdl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIzvzV0G
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aAMu1201364
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=; b=JY7D2TdltW2ipoYb
	VjIFsyBTVAktUaF4UDzk7mrbY7rKFNC7+fW8YLgTkKgLgoZZV2rm2eVv0xCFiFmn
	N7wCLHPYqD9XiaUwuB50i2VZkN5NX1vc6a4SSH4kWdwM6xJo7rfS44CcoN1/4b9M
	4mSY+R7ovgjA64/yMSJ9EnZKDutdKaMiwYwuNL5Y0vXzXKLSUIW4tlv7rn30OXGE
	XYkti0tqRnELtvhc7DdQo2VW/pRLxXD6lbkUrm9RBd1Ejuq4NU/+/hkz01xin+0u
	3oqRmuW0tJxaXJ2raKLdv9JLM9fyEKpDTTWu2o/zb7l+9RvsaJAMOojdft3qfbuB
	7sDTtg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8a6k6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:22 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso9326790a91.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 01:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622122; x=1799226922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
        b=jIzvzV0GUXU0w+UUS/dC1yKF9ppH0DdYpuz8rMg8damTOkV5p/P3HsYSX5jRrPdoXF
         WL5ILHmYh+jq+IdMCy7ymBL+r9iSJPd5aSUJ3NybOSaiLTZCW1b08O8+rleJ2JO6suNk
         uVO8w8XnDjVa4NuXguFwu5OsZ4WiWmadsLObNFNVCpig/NRf2NrqU255Vy+Fhcg2RLrk
         mTEE+nKSOAPujJSjQ/KKkhZKa8HT6egDVNLO/oj+F10wOlh2jSkubfFxXvLOsN/Didix
         jI1CW2MinY81BzI5v12LUsM+CbeeIgVAM9scMw2tBwBWWLrxJu5f7SRwBVzAm9eSYMpx
         Yy9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622122; x=1799226922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
        b=L1oH23hYr6EmpT2D9yfZRIjXHIyugkaGIk2A/cLIL2H/0rV2sLx3hk1OMr5PJjj0aT
         loFDjwlXszmMUvk7XnWixSjkLarzJYBW1qPOKo3wjleLqIA/dEWT71Lcl96eRodvdMw1
         LrV7M9OfV4ciUF7NCTBd6AIJ6MA0n2vX9joVmT27H9FP0abwe1W6dajbC3Fmm0h+CStl
         1hNAz1m/gSqJvzSIrLOFvhX8EenBBxawcueuODOrrEzoi7N7/dtoz4rMl8XUJlSwktjp
         PgTfyCMLWHscHxlPFSRJ27LtGnRRSAwzHo3vJwGvnEQpF/P57wLvZsq3SD+p8x5jSaRY
         KnSA==
X-Gm-Message-State: AB4q+uHaIS4BXD+nbLb2LaoDMGHCHVMBbe6pnf1PuWQevEMSbqfbCgXj
	lCHXtzVIfZbaKYlSMteWin3inY6qWLVCvuUGDoDayNGiQ/IL0iqCUBuBe7ql+KOwS205QjQQfy2
	nCaRgHq3iRziyx9/ZN9kbWkDwz7QBeNZy0LXKwKGNTxLk1u39WPzQRIfGmcJ3KEQ=
X-Gm-Gg: AZFdTZcP5LutVYgqdhDZBI4CcvXrJoeKSJV6wbTiEag6cKtptGA+EB+vIL0Y5vYswvG
	G+NBaAImTaqyNMvQIJbljeyLWhMuMpE77sQ4Rv95+AqA/ylmezl8nWITO04vz6/nQrXDJgU0wYN
	1DXosnMvoIWvOluvZZ6QAUGOkRZxTXSHr3oSCf6bneFrZQGZNblPnDS4SU6d08b/8V62t8QbYNj
	kMmAo0uqcb1F1hozJrNJ0ijIoASMSDVg3pdWskoYFW46b8gwrhoQ7MWZ//xwDYAYpeOKSuSIGSm
	7inxrC1idstb0iUqiFoQxH/j8/56rHcHh/paJUa6PAu7dmqTZryDsqSxYlwjTOrsI7L5fIW+EFw
	owzU3DaCqx2KE6r1NtnqI4+VkAxE9D+Tkn3Koqf4RL887z/jmBEP75BJ3WTXPDFuR5OaI2tgsap
	X4HOgiWCgxnthrO4M=
X-Received: by 2002:a17:90b:2642:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3bbbb44e53bmr20498282a91.21.1798622121901;
        Wed, 30 Dec 2026 01:15:21 -0800 (PST)
X-Received: by 2002:a17:90b:2642:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3bbbb44e53bmr20498268a91.21.1798622121397;
        Wed, 30 Dec 2026 01:15:21 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm34860463a91.2.2026.12.30.01.15.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:20 -0800 (PST)
Message-ID: <e6c3272a-1e90-4f74-9871-edd358ab911a@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:16 +0530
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
Subject: Re: [PATCH v7 1/6] usb: dwc3: qcom: Keep wakeup IRQ enable/disable
 balanced on failed resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-2-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290513@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290513@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXw+OjeL+A92DZ
 f0DYJB+4ZuBEorVGJ9vZRCvZ0drwlkawuDVMQXdawEuSxOH3Jv2ICYY5qbbiK0REqR3/MNJT0fI
 UjBGmrTb2N0LsxAmvny+Y8sO3USldmbbz+Hif/nO81rVX04WqaCshfYWf0COmzj2JgcuO1kS1Q1
 l0F7rjVs3y3MTdavL8BBbR/LmYdpPOJfRXXr1d5TE3k7cMdR9VsIZkT7Y4tk+nGhPpJKG8pYMes
 pXgDtaXW9vPPszsiP893rS7kqy7t3sy1hxug/3pTlM2AmIX9sMD8fQYNqSU+LSS4DMrtvOzCdX8
 gsTbyhe6i+01RYGN4pcXYd2NdxB3fvgbaQ09fjV/DdcDJazsadrmifMP2asCLRtdATdtN+Yldol
 0RRNGpci4q0yPe0SVaG910kFvm1+bAGqEQGm81Sxdp4EThZQS1g3GOqQYMuuPCIc1WGScDfSA29
 s9mLfITrYvzORzxFbow==
X-Proofpoint-ORIG-GUID: as0EpCB64EGCtW-zTG43cFOGgv9nM9ij
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34cbaa cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cPc_VquWGQTzqMiZBr4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: as0EpCB64EGCtW-zTG43cFOGgv9nM9ij
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX14n39w4RgjxJ
 o9i372BNHLZ+rMo8s/FLkEVmYyvHqp5MXOKuA5XAOiBTeFHaLMkuunLrd0PsTL1sCWdF368tzwG
 oMN5aKDdg3saWRpaEvnSDbGoaIeUPs0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:42 pm, sashiko-bot@kernel.org wrote:

>> Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> [Severity: Low]
> This fixes a bug in the original wakeup interrupt handling in
> dwc3_qcom_resume().  Should this include:
> 
>    Fixes: a4333c3a6ba9 ("usb: dwc3: Add Qualcomm DWC3 glue driver")
> 

This only hardens a failed-resume path, so I did not mark it for stable. 
Happy to add the tag if the maintainers prefer.

>>   }
> 
> [Severity: Medium]
> Can this leave port->usb2_speed out of sync with the armed DP/DM wakeup
> IRQs?
> 
> dwc3_qcom_suspend() overwrites ports[i].usb2_speed before calling
> dwc3_qcom_enable_interrupts().  If a resume during __dwc3_set_mode()
> skipped disarming IRQs because dwc->xhci was cleared, a later host suspend
> with a different USB2 speed updates usb2_speed while returning early here.
> 
> On the next host resume, dwc3_qcom_disable_port_interrupts() branches on
> the new usb2_speed and calls disable_irq_wake() and disable_irq_nosync()
> on a DP/DM IRQ that was never enabled, triggering an unbalanced wake
> disable warning in irq_set_irq_wake() while leaking the old DP/DM IRQ.
> 
> Moving the dwc3_qcom_read_usb2_speed() loop into
> dwc3_qcom_enable_interrupts() after the wakeup_irqs_armed check would keep
> port->usb2_speed consistent with the armed IRQ set.
> 

Agreed. The speed should only be sampled when the interrupts are 
actually armed, otherwise it can disagree with the armed DP/DM set. I 
will read it in dwc3_qcom_enable_interrupts(), after the 
wakeup_irqs_armed check, in the next version.

Faisal



