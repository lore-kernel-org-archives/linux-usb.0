Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808744;
	b=DIaSgksAeesuHWRjL4HVKFe3/wjJM2Av0wXhanGv2eBdrv+FQ6VJcuK/+h24b9k0NHPN
	 7K2XPakQfaKY3JaLsBHWz5kUlU6GxpSTAYZN5JrA2DvTMvAlqvQsBlvG+o9kVQI/GYum1
	 9fm2woaEvjZd3ihUVBkJa6T1lQ+ej0Ug5xwrxdpfdS7D12FSU5/NyppfNZQjsOBJ+HfM8
	 KrKo69taPcaD3O+qqCABGR2p2qUaB8JOCsSSNF3nTdOsSmEQAMpQXNn0EGAq463+5Zinf
	 LX4mZUeRqXE9IIlUpT5ugd1KSW2dcGndQ65csJhBLMnoo8iJj/W3fqrEY5nHNlVpdlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=;
	b=1vFsgwe2D0sEFJXeJQhAQmiYdwNUIyFOJwVIKNpGw3dd7PC+LOb6kCjgRhXUhZXBjNpq
	 LhWaAkMSe58WF7Y+44nwyPjGI9kE/l5RVpjtXfJl8hNVK0vnY2Z5a78ciksqT+2VkCpXZ
	 avv6rGSU04x1dEc4xyNDSUYolGFOSPtgFcLq4nKb6Snn4zBWvncocdT7ik9YOdCF1MFas
	 YHAy6OVcCBcfTXGlM9KS/YMC3YS/BgvTlFfrGYWHymR9e1l8VHzgtA44v9+X1XUbBiwxX
	 WZZtsBgYvTObK7JECgCp4dkSuvovX3EAFS8a3UtBz7lPO2cUrTNtyJ2/CTF89J0blGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kexDOGpy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TdMJLNw1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15043606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 09:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15043606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kexDOGpy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TdMJLNw1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aFfl1011761
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 09:32:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=; b=kexDOGpyY7/fW6c3
	VcqZLP3Ah/x7cRIRHcGOYskloWNDRn6rnYHzzNriKLBAd9NUVdhkVU8mdXvo3OFt
	Nh4MQ0yCwsQzPfwiVvlhW3/gMz1eIr/H8kreFGVoPq45e4KjuU9i3LWY5Q5BFJAU
	WYkLRdN+Gb09wiWkHdDBayZ8JmNTfYZwg7xYoz5OT1xReju9KMFtM2Z9Ku9+95Y6
	A4drLDjwI//W393twN8L6STpZG+nGgbdxSvN0HPU1TtPc+Jl83dBd2uT4ZVRlmyD
	8bP9TmHKOmdMfJ/0lsZxp5C7jn/7xlh69wTXoMGaMYWfJGIt7fbWP9mbcMTCUcfw
	QwEoZg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresapbh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 09:32:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so1610611cf.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 01:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808742; x=1797413542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=;
        b=TdMJLNw1IfKzuX7K12MWrLBy/CWrWe9N2yH4zCA4ef/ugzPTJpy1kmvkgXkoljffOS
         OBBAI4v4Q6B7j243mWuTy1mJ5EM2vDSlFsOtVdKtQ457necN2qF/2MuV87piDBquvFjw
         JiDq/UzyxGLzcaUhof20IxaMbdk0yolVaPFG0oZ1EviZnp2k0vLdti/DaMbNyFqMbVaK
         Mnx5ttjqp9n4ZdTLvkZmTOAgPmBkCGZJTQ/zIPJO1PyXPpI8A690wrBjHUFETSjjSyAD
         3HsbhOdp9ER+Y3CN9EOJHH8mQP5mjER+tSzj03dybV97PwBYufNpFm8LDxQGUGEEavAU
         cCfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808742; x=1797413542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=;
        b=XXWoAt+/5lcyioC9I1IU/YtamqVT47HiWyiZ7ttLCaahnz/k8zTNDQkxCEVUHVhqMu
         sEBuMXVwbp/5OV9it355qLUZS5s9IDXiQKZN2cf35QlXx+izBCYpgrT4cUD8hYJCP9vC
         KuQlBYhV414/Uzny8/dmbeL7T5f1zfoITS7ay+Ee+Q//ihYB5BD8JbTVBoMCUx7KFHfD
         skoB32flzxI41JXCyGLfNf33NsIdwhy0HhPRLfwnm4faXzSURNSZ/o/WkuuvL/10gB3m
         b0hOZ2/Zsl56NSGrv7qY+KfrXff0XG6IPUikdeSj4LKjzmVCG7gWQ0yD16LGtssXk1H6
         fuIA==
X-Forwarded-Encrypted: i=1; AL+hErGMjsSY/Zub/XXXkeuEN+Ir+ii4q2Flk4zTSccSW0bxUhWCYe8x0caT2rIzljubNSlnWreN9HgjvC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dkQ97FE+LBT6UsbuotqnGbyzEe2AjnRPyk8/+3I8pVksXTczW
	ew/u7Ep0gqWfxvJXUthuO14imGOccgOWh6AyrtwLe8A/2cLiT0+cIaPrXGBfVPLwNkHfyNx7RZO
	7/yi5Q5aa8Zl+MS8v/8djoJw85yt5j+nU7dipkLJ7N+ildfBDa5tb+3cayXpQa4Q=
X-Gm-Gg: AZFdTZeEyTJ3t6d216fgeW+XJ3P85Pvtn0uVMON7jlcYra3pFnR4QPjz+dYaPshIc/w
	UYYxLyOpvJ65hUzfvGpYRHniVFZCjEMk2b3b0Vi1SBErGaliMYjojJS8+WVRxh9UXRMDnwLoYbP
	+Wy23DdI5OZNaHvqKvTvKRIjCeORfhXBJlFSv5JrU4ovnLhlwAeLYkt8eBxb6trtXHE8eFX3LwK
	igd3fJVHPEvkqE60eKjNiDVdBSqNS0iC2ohmwPeEBcrbz8Hq5X46I2dlAVF//K2E/sdOJ7wv0hp
	LpjVZHeUHqLhMIGcxFxPAAJ1OF2D8Ccay8KxJZj1lCZxUQ0ips49MiA1m0eOnV8YgmnFO46hD8W
	krgG9h6VhyFF69YRUwEFE4nkfdfzcD3QJK5x6OAoszJvcuhtQ/WUgeAt0TAPFduNDGNEvXg==
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr24513721cf.5.1796808741923;
        Wed, 09 Dec 2026 01:32:21 -0800 (PST)
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr24513431cf.5.1796808741327;
        Wed, 09 Dec 2026 01:32:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm63387766b.3.2026.12.09.01.32.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:32:20 -0800 (PST)
Message-ID: <3fc9df5f-4d07-4164-bbf0-130ce702f741@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:32:18 +0100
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
Subject: Re: [PATCH v4 08/14] thunderbolt: Decouple ICM probe from NHI core
 via .select_cm hook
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
 <20261205083342.4009278-9-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-9-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX4e2OqtHJBjjT
 VIEw9i3BNkWhJVqBuVW3qmFw9mo9CQrPINDF94Dhh9rs2i0sHn5I1p2UBMG3306CG6TTqQozHMO
 Sh5B/9hpb8wZ2BosrwbLu25WkoN6fCY=
X-Proofpoint-ORIG-GUID: dGFuriB5SnTFokonaN3B4C58ukchDFWd
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b192027 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=mpaa-ttXAAAA:8 a=HsnXUB6LjxI_zG1muzUA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXy6rgZpn2I2QJ
 tsudYBtbIPyPWyIeFnqCleZAITx/CEq2MeIlUShh5wcIDDjlppa1pG+GVcGENk/HWENvIAOOk37
 mYvfUnU9puV4rQvBk80WnJgJzPGRkiIEfNxuBs1Lx2l3EEsvlcQkxPrpzlJpOEAMGhOoWrl0Lie
 3M6GU/LBG4ro7F/CMX5p4QPW4heesiRd2/aFQ40TXUqWkCvQyfHB60X1Fvq1mFYC6sTSrrdZ8fc
 ub5kwASv/I/3M2TOP5vRbOeAciiJtQtXmaqzsoKhA+0PNERzK/Ftk/4L6Cu/J412HviSgBK+pn/
 LKcZQmN+35ptz3EYATbIQ6UJLln5GjWU+gRvk6BXuhXULIduw4VyXwqvf1Dp5zJkSK1k3n0C61s
 +ZZ6WNWbcximkUpMHNgdkMCX4KClDyKTHEXPqEAmlq9JOB/n9ReFB5gqowTtzocGa6rinI5wvTL
 fPA+zOhrmPQYHybUS5Q==
X-Proofpoint-GUID: dGFuriB5SnTFokonaN3B4C58ukchDFWd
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
> Currently, nhi_select_cm() in nhi.c directly invokes icm_probe() when
> operating in non-native ACPI mode. This tightly couples the generic NHI
> core with the Intel Connection Manager (ICM), which is specific to PCIe
> controllers.
> 
> To allow the NHI core to support non-PCIe platform devices (which only
> use software CM) and to cleanly decouple ICM from the core framework,
> introduce an optional .select_cm() callback to struct tb_nhi_ops.
> 
> Move the icm_probe() call into pci.c as nhi_pci_select_cm(). Non-PCIe
> drivers can omit this hook to automatically use the standard software
> connection manager.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>

This tag chain doesn't make sense as-is, either take authorship and
drop my tag, or keep authorship and the sign-off. This is a
borderline mechanical change so I don't mind either way

in any case

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
