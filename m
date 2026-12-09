Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807893;
	b=ZT3U2sR3p+d5S79uu3C8qXAYYhdu/QqjkNIxLyRsvLMHb8752l5smFYb8xPgIjwQ71b5
	 0y/P5u1oE9Z0iDEVjIKqkzqHQR3n0ljTDJjcYKrJjpHRfLmTm8kEZwytAb5geJ8M4Kv9f
	 USVq5VM78hQ/5/KWs3FHsIpx9c/ULfZOkyGNPZqPvpY8BxYOzkoB2TS1fHj760Jfn4GNN
	 1xar2qI43/LQXM9A1HMUFz6He0SD6VQ6y3oG66xA66FhLtIAOCsOWQGB7jxlRyEKK9FDj
	 hlKT/5r41guNUHTbvKEuNGN5lbUgdXLnVM3wU2a/StQ+x8T/HOgJgnGZUj9xMRFepMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=;
	b=oi/zXyRMIMZ8TVHbMOmGSi6rajnyW6Kajs2C3Qowv4pIHvJ+2awHz6DOGH9/izuUwwLg
	 Wn7s2P6cDWYduT9m0fOCZjDQMhA25qdRydy+1kGp7G5JznCPLtnrmN68qvZdpxud+3DaK
	 sEJVmEa1XZjgo4TeNnKt8y0T2cVozsWJMw+0MfBnT42ILzK19uV+2aV9AGb5W3VsuT3T7
	 JVGawZjyizW9Izi6mmrHYMFiY2eVFRQG5dp0MBFILY/ZUqmS5htnLSoZcn5gaBolPV2Ys
	 NzAqNCo0emeG94zZrMJHcrH6jHGPT02lN3M7YZETHSNEj2Ebr112oFs0lJK7xR0PG2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WEjCPFDv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VF0Gnmyr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5AE606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 09:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WEjCPFDv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VF0Gnmyr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSEv1111156
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 09:18:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=; b=WEjCPFDvSTyEvmY2
	YHnriRtYkIyRKaK/1Cf+ByZSKHbCEYm8SRo1ZyLucCwAk1JqmWawf4kuIPhMODew
	EbJ2pYYxCWljj2kkI7M6GvawvRdECaCtkd5p9K0OtqNe+SEeQ/ZeZ5x8Mp0FQptl
	OtM6QzfCUTUvcc+atOMKpHAMPWxCqHX8DIkHnxwfuT3ISsL0sD2f0Z/Eo2Ju1L4b
	ugB8sv6nBKa89H6p1OsBKZm1AQg5ZTAwN9E5e2dqvf6yNMRZggoJucK7oMxzA2mq
	hWTlZaTbFDWFWrRJ2a+mYcDcoLS0BPy2HeEmUALW9Z0EEgOqFl+oS+zdh+FzFIaS
	PMYqTw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1ats5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 09:18:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5476f5bd009so1996231cf.3
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 01:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796807891; x=1797412691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=;
        b=VF0Gnmyr+8G7ZNLar6Oz0TUiAU2u81/RoBkBUkJLJe9+R+riILYdP+Kt3Fd8p0r4CU
         pu3PnBjBYkFWk0N6ygs/hfIWu5EC5wj3jPuojCs6/B8pvsDFFNoDLCX3aAfqrcd2GRgm
         DjLgUVyCV0pTlZ9ZtG5M9866iHRETGGRh8Q0n5MS9Kup49r9SmGsGku6q+IThwxCvDBV
         mM494tLt39Xp4FOz+T5k3WJgwlSXyNLvJBr0Kz2Xt25qWfMSkIi+98jhCqNIvmsQbOC5
         CTHnVMYWBDGT9aGvVp6SFIczLTq19FQDSeRn0UFSqz9T7GAwBsyy02uTsNAByAKYeyLg
         7JyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807891; x=1797412691;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SnV+QbkHQhKnDhJHki/Xdlr2oXRPHDGeDdBSVWj35tU=;
        b=1Y3qucoR37W/mHFSvEKmlm6gsTyU62sURhNsfgIb2uwZfEgQzw7w/DaQDJGFfwmHI8
         lqElGe2f6GFMYAIrjFbZNbZhoEdntbRpYNJbUwo/eaDYAC6av+kUko7+SZ+zBkco+4sM
         RewaZRtCrj59hdskz5iB54Z4PIJwFnDRa79rXvb88QNyPx+XI9DJh5ctsiDC4tHitrsS
         Um0Aqs4sk9wnuavAGJRJVdqrQ368dvTzBwUJxrERhzqfPLzrl3UOTGt/FiKeFe1JFG3d
         FuZI0M1Tuo5+x18Q5zIO1shuOW0sMfhSTFiQi99rvibIvQgATXrd10xa7+4cEiIWPAqQ
         90eg==
X-Forwarded-Encrypted: i=1; AL+hErGEiSji1H2mLJ7SMWs9uYCnN5lHJVbMmtOcAaha/E6uwWY2mbmj0WFI1BUUAa8khrPipwHLRtd9KDo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TJHjpZShvKmekYKmEMSjTcEpyfK8SwfglOS6ysDZ9vO8X0qaI
	aSd8grCK0lhlip2V+OE456Q5ucjhJPX+Vl8FN0ynxWE0eGNKwAIOyxl2uWBiQFZckE9LOLaLzDU
	pbkhkB2K0T5BzK0nMCw/eP6AaBLjluC32ZjHTA/1kwV2iNSS7dMuw5PbzADEwIFg=
X-Gm-Gg: AZFdTZfgrkMLcJW+FN3MjXeFSWwOaozBjJrggRWE/Zs+8y9BDurPDFQe1RNXcC5rH4s
	71K0AwlJyRoaRBwXMuPdQDFfUlywXiJR2Nv4wWnd+036FCVAnKCiFcVp98cTpdvrBJv/jRvrMJ1
	qRWiu0NxooaIpRCkNRC8R01OPPAFY/cs7/jvoubK8X/qbWeeelheeGD7OVQPBSqwMdPKUUWotuW
	ecuB08gl4GE/xGwj598Mm6E8mFvBcQScXX0tzVBAZmbKZx3YWCN3GoUyMtkMdMUpGD+bwSk97LQ
	AQMrKc3PcOL/Opk4omXgpHcW3hlo6Qlq5bGanSq5tB5ht6Ak1gPq4zj6Hm1x1cebnLvOkUIwKzZ
	TLFWsb87r9/+q2+V1srBPtWbs3DAY1aPwvoYxXMhIRDqgnmOq+xLqDmJ7bd4x8UoksY+GUw==
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28042241cf.2.1796807891314;
        Wed, 09 Dec 2026 01:18:11 -0800 (PST)
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28041891cf.2.1796807890767;
        Wed, 09 Dec 2026 01:18:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c6eab0sm60720666b.64.2026.12.09.01.18.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:18:09 -0800 (PST)
Message-ID: <95f22300-6c71-4d46-9011-637c1e1d00e3@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:18:07 +0100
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
Subject: Re: [PATCH v4 01/14] thunderbolt: Fix error handling and unwind paths
 in nhi_probe()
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
 <20261205083342.4009278-2-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-2-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ZTg2n3_iKy8YjZ-SxxUJicrpKVBjwF2Q
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b191cd4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=w9-ePiQOUXkxLEX2OdsA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX787Ocg2irQsB
 R0WFz+QC7lEYTwQLd8lmFInEB6RzX/DcGkEVAXNM67jZ403iN+DlMPMGO22FjwuXGrDdbzwsLdZ
 9gtbVwdQd4/50ewWwQl6agsTCuNhNZBVGNdVF9fqFy0U3c/uOGc9xBtv4ika/QV+t5fcq2aZczh
 zjLKrgJTBnzeBnU1561joSFXmdfHm+s198rgjAc/1eED+4pJN6bkNkJoFcFf4JaE30/qz4Vzs9a
 qgUfs9xiemKzBxHawp3xnkMNMe4ORQaGQQJ0EsbU2bxfkc9q8qYX3tPx6lIMAQRC+0DovEsYbhm
 Vsuf8BSvvpxnVncyrA6dK3zkOLIOLX8m4m6EKKN+idI848qvpJ1kYc2ow77SDFYr3ew+MaiwAAD
 oIUy6/g+u1XESRjEqZwhBy2niBG00PM/Zrsb/Hw54rmgqUHWAN5DzcOlICd61UE/23h88cDCYJ8
 NQR1fPmp/RneHHJIU1A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX89kenROJWoG+
 //hhHBXKSNmOEkvodDEAk23VDYhcDAIjAKDeg3pGxgfD+oDMIMyUOXR58IFUdd82SaWIZK2663l
 Jq6aRTNTNnKGCLSjb804i1mCb2948JA=
X-Proofpoint-GUID: ZTg2n3_iKy8YjZ-SxxUJicrpKVBjwF2Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090033

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Currently, nhi_probe() has several issues in its error unwind
> paths:
> 
> 1. Incomplete cleanup on failure:
> If an error occurs after interrupts are initialized, such as in
> nhi->ops->init() or nhi_select_cm(), nhi_probe() immediately
> returns without calling nhi_shutdown().
> This leaves resources uncleaned:
> - Hardware interrupt registers remain unmasked.
> - Any scheduled nhi->interrupt_work is not flushed before the driver
>   core frees the tb_nhi structure, risking a use-after-free.
> - For Ice Lake PCIe controllers, icl_nhi_ops.init powers on the
>   controller, but icl_nhi_shutdown() is never called to turn
>   force-power back off, leaking power.
> 
> 2. Fragile initialization order:
> dma_set_mask_and_coherent() and spin_lock_init(&nhi->lock) are called
> after nhi->ops->init_interrupts(). If a hardware interrupt fires
> immediately upon registration, nhi_msi() schedules interrupt_work,
> which acquires &nhi->lock before it is initialized. Furthermore, if
> DMA mask configuration fails, interrupts have already been allocated
> and must be torn down.
> 
> Improve the probe sequence and error handling:
> - Move dma_set_mask_and_coherent() and spin_lock_init() before
>   nhi->ops->init_interrupts(). If DMA mask setup fails, exit early
>   before interrupts are enabled.
> - Handle post-interrupt error paths by nhi_shutdown().
> 
> Fixes: e241d98e04ef ("thunderbolt: Separate out common NHI bits")

Sashiko points out some issues are older than that

in any case:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
