Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375093;
	b=5d0oiJV6P6lOS6rFzm+RQA3X5FM+69koZYxD6AxZ+It/fTwKnTlPykxqxSj3UGL14Ah5
	 WXGd6nxYy9VsnAPbkMLCq4UIPwMYOunntnHT8fkfi+CLN2NEKjHmGDikzs3d4rXBlPD00
	 KzphbHH4ahIiTKe+8enO2AwTewBAvLkSheFKbYwf9iDDNkJlB/wGu6adOH+sJFH3p1DWT
	 S9G8+Pbb+8S7BDwoiXmuyj8Of7Ub3CgLSxO0r3q9AY7kmOomdUlggjke9kmQqa4d33g/8
	 uq6KpZi+PMGKL8v7ov5DnQ1eE7qzkId3vsc/4hoRZ5bYkmWAEiUHfzbLrdNEfa2OoUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fxEIT9KTFYUhEqZ7b9MiC3ZCaSFYZs35L+baauSPWZo=;
	b=kwgzaSkSm5DWC50wXeXEekvoWROdHdtGukhtK9m7CVxZzwqDSv1GLeCMqyFQZaGpkFKl
	 /YXbTY5K1x7wp2n346Y3Nc7dcOxu5imkWejoTUwefIeIobh79yTwRPwtoC13eIpP4BYx0
	 sOyI9/VXmMyAviV0doeXEl5FMZ0w1+U9YBOlEFV2merLug1hgZlXjoo6hLilMnYCb8dCh
	 xCWH883urvn4+/Q90jM6eHG/LIe8LeT7Y5AZd0nsTArTi8ODMXcDv9FWfor0v0s6Uc9Vn
	 tAip6uz4o9l72ptBP9cQeRHN9mvtj3tNf1EA1ODTKDuTiadnX+1uiH2hA6hhBIXG5sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N+rQYaij;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aneVKq2h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6204B606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 09:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6204B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N+rQYaij;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aneVKq2h
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GDJH1059592
	for <linux-usb@vger.kernel.org>; Fri, 4 Dec 2026 09:04:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fxEIT9KTFYUhEqZ7b9MiC3ZCaSFYZs35L+baauSPWZo=; b=N+rQYaijSlxNK/IA
	BuSxEb6eC97Vve34MQJHpXEDfIb0XDtOWtKWWNMw6+NbCmWhO2gYDYb3uqwIskLu
	C9zKVR9AmkvLtcvSujrAquoVhdyjb4wF1GPjf9OeDDO2aaimO02mgnTLG1yzt4TM
	6giTpA65gvbf4M0za3dmcGWRl0xf28EJ+pUNva6qElQNzwhN4YBG4GsZqFc5zEUK
	3mrbcgFRKVopPiBgxBms00GquovDetzIhs61Al6d0Vij3d2aVtLO44wrQHL6Pkn/
	+CtExurkt9qbv+n98h/a6Ox27V9hdNo0M5A1m8QzlhsqAtj9yMDN2/BetbuwWJuz
	5v3SkQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0nj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 09:04:52 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so529507b3a.1
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 01:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796375092; x=1796979892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxEIT9KTFYUhEqZ7b9MiC3ZCaSFYZs35L+baauSPWZo=;
        b=aneVKq2hc89HJNsOU2rlK+j71YHN5rjqwm7z1va45a1FCUThCJVw7nUkjKI5HaKMHH
         cvuvBe0yS0xypzacqjGWleNA0RcCV4YsTQLo+/Zq3dFVsMLOjUA6FXb1Ft8BR8eIOOyK
         vQFSJA7FVajLziRLaDiE/QJ02VU6B30tXmoXIqVyhkq+4Gd2slRBQehag7IMsGE9Ws5Q
         piD6egcka45MjeSCmn+88yOwYVHxgMkbEqjksRKeb+3lMaMXy3SnalPewt0yOVYAjn5t
         Cc8gGYQV5JDoDnTtm83u1SJZzcFtBcV5c/D/38eBfcuYUFpVqaWLzpz8h3HHnPOfP1jD
         MTmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375092; x=1796979892;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxEIT9KTFYUhEqZ7b9MiC3ZCaSFYZs35L+baauSPWZo=;
        b=nVYbqCevSve8LuBKFmQyvAUGK+ZxSj0H5gquyxz84YytwOysSAVDSycvQh96LDIX7t
         Q8Dhf8VdStbznCICidwTLupA9m3SRa5wQ/MqskEaYXMU5vbtAhl+/HzCi+t3YYzVa1mg
         VWvTJ4y+wIMaW9BVqvdB6pBfPJZ1jMNDHeNwCG0cdoWbtna61aVt5rJ2wLxA4OsjqRhE
         HqxcNmEVrF+DzyuAcAqFB2oF/6x6GDDJDUU2fkEbXr9AiM4GdJG+7Gqa+NpA6p6fM0Hz
         HqIPsTOF/ndOneUQl8CadIWWCQG7RbAWKvMvL90jENAV+m66JsP31BOpL6b6moMMwiRY
         A1Tw==
X-Gm-Message-State: APuU4Z+mmUegwRbKv20OfBzLP6o0oNGARcTMXE0uIB1h0uiWDZWpe8DI
	Hh+WPXWv53s0U3thmVzuA5JqLtgRCOZ/fr/i0Bh7f3FaZttUZlZRGROcqYo3EC7qVPfg+T5Slbg
	dKAwCo5KBqGaI+OL2fqvpGpEVk04G+3CRDM0OhHB6p6Hysswazgs8xTGlfAlybiQ=
X-Gm-Gg: AZFdTZfvhY/c5bUBucEozKS0NcHsQawB21zkDeMn9TBl4p3chFeJgzcIwyCqoKCsyrZ
	nLhS4zOIEoTYiLQGqYukUFRtTrxf+3KQ/ILRpGtR+uNMFjy1Z+huRrIfmwvoP3qx/OpdWEPJjxB
	ZSTBjlvmCqlUDgYSQMryNB0DKfyUn40WFSNAIizdU6uZHTckoVYoiIuJDlD2864hYo+64PrupzL
	ARarX6NTTtiB0dUGjYsGCTj/kZ01WBJW3t5ZtgnaqtGHAQcHiBH/MMhbufnJCWQfX6q/wEKgk7D
	fY7pJlEmyfVCnxKq5JzdfHaGzc38vkh7XZwpzdeL/fFzMvMFJ+OKJps/VWJpv4QtmwqgP8kvd8A
	7UTQ4jF8oH4HMJ0CWkTBB0BhYu+QdvPOL72jQKe0p0rarhtECQlIE1FQEwdoWudiWVF9lb2h2j+
	/9+A==
X-Received: by 2002:a17:90b:58c6:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b5e06a0844mr1089458a91.27.1796375091525;
        Fri, 04 Dec 2026 01:04:51 -0800 (PST)
X-Received: by 2002:a17:90b:58c6:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b5e06a0844mr1089433a91.27.1796375090997;
        Fri, 04 Dec 2026 01:04:50 -0800 (PST)
Received: from [192.168.1.26] ([76.167.124.216])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm8673526a91.15.2026.12.04.01.04.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:04:50 -0800 (PST)
Message-ID: <bf2085a9-a863-4d3d-9351-d5195f3664f0@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 01:04:49 -0800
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
Subject: Re: [PATCH v8 3/4] ALSA: usb-audio: qcom: tag sideband endpoints
 before ring allocation
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org
References: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
 <20261201-16k_offload_v1_b4-v8-3-aad08c457d7e@oss.qualcomm.com>
 <sashiko-outbox-244376@kernel.org>
Content-Language: en-US
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-244376@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfXxINqpPrYwYha
 Yy5t8WcwGyNC+4NtQXjqN81gGx2yhvT1SsKGEljPYMdrZyNueyfPEwrc7WLuLAaFEIcCN8GI6z4
 mDHTFt2XKwnnbfI3y8CgrrHhUjsi5mDvqFxDDu7Y4+YsUmGEBHSKEvHTP5EZiRG4rHQoKRt9pWR
 lvG0GKHPWxMH6BMwBJ+2PevgsTj5SDT6MFrtFdmrsT3dwuzucV+qtk8/UEQ5cTIZCTotD8v2MqT
 KCV6ZdnmL8tMgBH5uSHrF49UqT7nM0haKfLwqbLhoP4aakwKNt0AoZnWUmr27jxgZUkLiSA8HwK
 bJrKNctJjMejDqU1UYpBdBCcRW5I7gQEqEt7PvihoYZJEb/9DpIFCHXceDWTUL69T8ZG7t3uizB
 7xE74HaRSslT+FTnvODySp8+BT+mdOpPzUWdFQPQxRyPI17YVesGGiRaMv67MKmMWoKxWUn+AnW
 lOt1AMRS8C04VtFHz6Q==
X-Proofpoint-ORIG-GUID: uECqo0xyNjlTR7ZrLu53HpgVkaSWoNx-
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b128234 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=jLiqPQF7yFVFeg7DRIoZ9g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UzKP638_H5QIpOIJUdQA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX5DkuyTfBG4sh
 2Ly6/5BdV3PgGUY1Yjihhp0gELIvR6JfetcNsx5bwZMrxavkz41KGhDi/PDqdGt6mdJycbUUVNg
 6uAwMlGkfi12JxtondTU5VhHBdcWzBM=
X-Proofpoint-GUID: uECqo0xyNjlTR7ZrLu53HpgVkaSWoNx-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040035



On 12/1/2026 3:16 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] usb: xhci: xhci_sideband_add_endpoint() rejects existing
>    ep->ring too early
> --
> 
> commit b9ffa7500ce27332d8a4a070f26d4eaeefa92e40
> Author: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
> 
> ALSA: usb-audio: qcom: tag sideband endpoints before ring allocation
> 
> This commit moves the xhci_sideband_add_endpoint() calls in
> enable_audio_stream() ahead of snd_usb_endpoint_prepare() so endpoint
> transfer rings are allocated with ep->no_pool_alloc set, and rejects
> adding sideband endpoints that already have a transfer ring allocated.
> 
>> diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
>> index d28ff17411661..30c058a5988f2 100644
>> --- a/drivers/usb/host/xhci-sideband.c
>> +++ b/drivers/usb/host/xhci-sideband.c
>> @@ -225,6 +225,8 @@ EXPORT_SYMBOL_GPL(xhci_sideband_notify_ep_ring_free);
>>    * After an endpoint is added the sideband client can get the endpoint transfer
>>    * ring buffer by calling xhci_sideband_endpoint_buffer()
>>    *
>> + * The endpoint must be added before its transfer ring is allocated.
>> + *
>>    * Return: 0 on success, negative error otherwise.
>>    */
>>   int
>> @@ -255,7 +257,7 @@ xhci_sideband_add_endpoint(struct xhci_sideband *sb,
>>   	 * and let this function add the endpoint and allocate the ring buffer
>>   	 * with the smallest common DMA mask
>>   	 */
>> -	if (sb->eps[ep_index] || ep->sideband)
>> +	if (sb->eps[ep_index] || ep->sideband || ep->ring || ep->new_ring)
>>   		return -EBUSY;
> 
> [Severity: Medium]
> Can checking ep->ring here cause enable_audio_stream() to fail with
> -EBUSY when an old transfer ring is still present before
> snd_usb_endpoint_prepare() replaces it?
> 
> For example, when QUIRK_FLAG_IFACE_SKIP_CLOSE is set, closing a stream
> skips switching back to altsetting 0 and leaves ep->ring allocated until
> the next snd_usb_endpoint_prepare() deselects and re-enables the
> altsetting:
> 
> sound/usb/endpoint.c:snd_usb_endpoint_close() {
>      ...
> 	if (!--ep->iface_ref->opened &&
> 		!(chip->quirk_flags & QUIRK_FLAG_IFACE_SKIP_CLOSE))
> 		endpoint_set_interface(chip, ep, false);
>      ...
> }
> 
> Because enable_audio_stream() now calls xhci_sideband_add_endpoint()
> before snd_usb_endpoint_prepare(), starting a second offloaded stream on
> such a device (or on a device whose altsetting 0 defines the endpoint)
> sees the existing ep->ring and fails with -EBUSY, even though
> snd_usb_endpoint_prepare() is about to free and reallocate that ring.
> 

Not fully convinced that is a concern as we're not setting that quirk, and 
never expecting to.  In the end, I think the bigger concern is that if 16k+ 
pages are used, it needs to be ensured that the rings are allocated from 
the dma alloc call instead of the segment pool, which this will prevent.

Thanks
Wesley Cheng

