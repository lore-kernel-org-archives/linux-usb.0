Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809144;
	b=appACyQMYwNlG4JhBYzLXOzRUQVd2epRYAPBz9mQqhGohq3GCHAeyTVdWKVWOfOWM+2b
	 ID0n306jwlSAHXa4nCaRAqSVzHyRhRiwT2CEos7HNyjUk6KhmjGufSdlNMuD3NkbdXS1v
	 hdk3pu+YDmZddW9DsuPLFK97Lgqlc5AEOQ50gvBLhLVziS7euPqHX+xZGeNAI3yStHmYW
	 XW3Gqo1MuFQO2juLXAB9QTOB+wXYrZNETYB522BAjdX0vSrid8OMcqL6w6Ju6QkaGqjhR
	 +TtPgGEfTx5vW8Sn/JoBS3JswReU1HNL57q3p8dUAoq/0LCUaw/YWCANdzzYrAzuu3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=;
	b=GF2VVrJSKa7NFff/vN6iztpyHWsHP7AX/5ZxqX0yfNi2cl9K8Js5kkggQ2S6sOqc+9Ed
	 tKWjrvTwZ/MoCg6n5JWBKAw585ftBwsbHMJWLd2EdFWIwvmFVnoGW1bkxtbvzReOW4Gl3
	 52FrgTDqeSypUq+tOAlFG+N3677vrkCIyR3rXUTLpN/WHrXn/hciY+zVh7+oJgQOgRtYu
	 i3Y3gIvJaZv5sYmspSxaY+YIq4xmoO1VEktBkwbRG1mPOV0dpBwRMR79qfh0U6R4Q9s1W
	 YbHjBwy5gqzJy1Lxu0PlVjiKHKrfwdcEcim82W5GMRVOwCq0/zw3k0P+951KfLKH1/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6fTfh1x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etn4sT06;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE358606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 09:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE358606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6fTfh1x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etn4sT06
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aFmH1011786
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 09:39:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=; b=N6fTfh1xurnOeY4s
	aiF4az0SCq0ByoXqawwzA+KgRCx5LFbfYrCKD8TNTezsSpS0suwqw839ekkdAFlV
	++Me+Yzs8tMmIf/8pVaWacGxo3rByTTTOVeC7ul+xDoBE+9TNSW57ADV29SyxVCZ
	u1L3FgPCrRgaOwl6rbxOgCzHIAiMT6+GqyuJurhldQKbtXlrOzE6o40WWgBB8uIv
	vaTazsoF6L9UYJHAlhK6u15knqQvu5jr0457WdX4///511lLDJRbZADgRoEfJ5Wv
	b4xSqIhN5J3d6kpf/Nk2yN3GbUYnF8a/a8mgjTSQ5GFFcxMJbSydY5pp9KauiM2Y
	4dJVHA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresaqfw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 09:39:03 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so1618991cf.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 01:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809142; x=1797413942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=;
        b=etn4sT068XFKgakpY3+GMYXsMuXF5Z7cG4hbLEvAo1Y/l4E//KZe8j4QAO7dI2Qjrb
         R9lIZaXxRAScODbY+Ap/nUiV4/hECYw/g0S7McDhz7WqcdOEb9aJMsBbKDi8UfJkJ9AY
         Qzky/WjvSYXZ3X+ucN4A6xx2LqC504fNEEdxaM5sXqWMLyiwILxhI+rER1hAbcV0AGkU
         Qvuh0wwh0f75bsm/oI3xZqTUaIkniQpkXqbFI/ZWuP3uqFFVREIPwYRlAXBma0wKTyHX
         wtLtB9PduljPtEKk1u5hN8n85YthDqKRfn7LcUYKJ2+5bAh1djj2XPToHMux7+Kl67Nw
         CcMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809142; x=1797413942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=;
        b=AQHKSjsBK3gbr566KsQg5G/J1MXT4gdv0E0bzH8IUZl6geWVs98CPeIKqujehtfrdw
         wen9qmYV7SnVThyH90N2EW3PvDBXHqn00Z09mbRUUk7EUUuZ8KgKCRk2tFCzrZcNI7eX
         g3UquuUylQju6iWaE66cWWp0N6P6E0icAz/l5zPk1ZvilEFTNtzO1qkwjj0a8oCbvY7i
         2USUQBkyneKv56nKZZet6P/Hj5iOieCGqwy/WbRK2eHKVmJArV+ZUeBG4UfmKuJ3H150
         0DVteW/fICAsS24AFE3EBgvo00mSDahmrGad9iMlSdyLVoP+Xxs1z44GPPyHBu/zJMqi
         a0yw==
X-Forwarded-Encrypted: i=1; AL+hErFxR+RmeLZMKfnzWHu40+gJqT9S3vU7eqLY1+QfYUb4V/KFBlpudiOsGHCdgPjDjD/xx8CnATMekoA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IXGrqkdidNwSrR93UKqyO1j2ZS0AS5QC7OQAUeWiVXSp8HbVB
	ae96063PMeyHSUrEuX6YGF1NhRdOBTvz/9hauGgD/yP/whaVbhDb9tE2PkwgqwAgT7zq4UxiwtH
	a1u1vfyqq8fmmY8/yCgyPBajAOJndBIzV/mgRRdLXcNIvO2nlLYaPccyqtC1n0XeMuwSUe3o=
X-Gm-Gg: AZFdTZcc0Omp/+tGkbTWk8eXmT/4bQugsrnP19xHMV4iJBzN+BuRDGkcMQPB068ZlsC
	ZrrT6i80HOs5x/l12dFmEoh0qDNFsPNyByTF1ypp10n8pt3McMvY3J3EbNOxRUrqen2ymNcWEty
	iyU97Rau9efDkClThhex1R4nFElb5JVQzal1YLLgYb1sB3mvn5hilwTpx5kOhvwE+Ois5y1c+C8
	WgC7xD0zMrbo/ycN+no1YodWgzBfsOPkVaE0JGzU6rb7SIA+5uxRSz/AAMgR1gMVOW5pT1uDxhe
	Oyawl5H0pD+xMmn82qA9ZcsabUF0Jr76y4klU+l76GznQZW3ToFkJeMB0b2hOWwgsiDx+J51G0j
	lj00ZsSbHxVdzWl2AH/DXD8Boors+hwO75aBHVVhHxJ8Db5RzPGYqDvKBaI9GHQIxkW/85w==
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28628301cf.2.1796809142035;
        Wed, 09 Dec 2026 01:39:02 -0800 (PST)
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28628031cf.2.1796809141374;
        Wed, 09 Dec 2026 01:39:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm64833966b.87.2026.12.09.01.38.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:39:00 -0800 (PST)
Message-ID: <f89acfdf-717b-443d-8169-acd0be52aa42@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:38:58 +0100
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
Subject: Re: [PATCH v4 14/14] thunderbolt: Drop WARN_ON() in
 tb_disconnect_pci()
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
 <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX9Hfxnoib+8jo
 LPaxDq5E+C5+3f9MxIXF76phpQiaTrim2Fmv/syNAEmKrJs7gYjeCIvYAmz4QOQ9Maxkqd9+cVC
 0WN+q3fSC43Mwtn1gZF8578RDWe25WM=
X-Proofpoint-ORIG-GUID: yHJGMmCKNomxKpdAlTvRyg7fLyVF5m-T
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b1921b7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=RrsV2TEJT9L6CySx8DMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX+4UM0m584TT1
 nSFKseAQSQTOJHJKYNsK8Ix7clgHC9uJdqqIFSf9z1Y+QCoBcY0BCoMTtFCVsUr46yh42UJISsn
 hBmqJK9xFOX1hXtfk5oZ5DpQod9ckGYlKMygfqhkNNpgx2gFUqVvaaH9JWrzZVQXbbp2MWLiJe5
 7L/d6Q6FKT6y7FuIimVHhZSTaosQoi5d5zOCotKV/Ge6AVLsCHT+b7R21RKFYOrjlFyhXSGZGQr
 Uu+fz4YKA/0HODl8/Sw2V7eA5Z+NZf3WgyPOQvsyutgXDu8xtWoypTcMxKemgFzYQvWOlgESijK
 rVAB1P4KKWJ1J7Im1bW6lYc6rSor1G8KRKvwEu/MvEO/tbwDkuFBMOH0BFI5nVx/fo0HrVC19sR
 xR73m3UvoWNbdmfRvwsDMgtk6CSm0pJNNk3re5TP4q00XNJt4vJA53XgE8fZQLvA30EYm/fgB0H
 GIwJQ4Nyd1KTqenpuQA==
X-Proofpoint-GUID: yHJGMmCKNomxKpdAlTvRyg7fLyVF5m-T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090035

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> tb_disconnect_pci() uses WARN_ON() if the upstream PCIe adapter port
> or the associated PCIe tunnel cannot be found. This triggers a full
> kernel stack trace in dmesg.
> 
> However, tb_disconnect_pci() is invoked when userspace deauthorizes
> a router via sysfs (writing 0 to 'authorized'). Under dynamic runtime
> conditions, an upstream port or active tunnel may not exist.
> For example:
> - If a USB4 router fails to resume or is unplugged during system/link
>   sleep, the disconnect flow may tear down and free the PCIe tunnel
>   before userspace deauthorization runs.
> - If PCIe tunnel activation previously failed (e.g., due to link
>   training or Type-C handshake hiccups), the tunnel was never
>   established in the first place.
> 
> it seems unnecessary due to it does not indicate a kernel bug.
> Furthermore, it causes unnecessary kernel panics on systems
> booted with panic_on_warn.
> 
> Since -ENODEV is already returned to notify callers, simply drop the
> WARN_ON() checks while keeping the -ENODEV return.
> 
> Fixes: 3da88be24997 ("thunderbolt: Add support for de-authorizing devices")
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
