Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585548;
	b=SBzAW9wZ+B3ywFDuZ4M5G5Gw4DH6eIDcCcqPuZV7JaeEj+/UjrpNnzZOomraEYGNcvnZ
	 4z2D/GxlmF8edHG5dkyKce1sKUZGzZ2m/rMAHV6ddT9m9Bgt1XIvaAuo0pjADRLbsC3fI
	 bcMtslLogksT85ItCOd5918muY27X2UN/jMYF6gN9f/tcr5CBqo+VEsrfF7v5CIq4vvl7
	 QtuFpS67yFlQT4CR6WImrDqnicK1XbNkA69Rvq5DAolqsyzMII5UkQ1KA6SvPvaUw+Vng
	 8dTC6AcucQrkII22bOY6Dq/O4ar6an4XV5EpiL/ZVimqrMeH2TYYuGO9WtATbLs98fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=;
	b=N20WEB5Qivw//PNt1B3kl8SlZZUGD17EvJ/mS8UYaooUwyy7bPHch0JqRKgpASjmOUSf
	 Z9NaWuYuBIxU5+J+e68OJsXKVLHuRSZs3I44e3zLua24ADH/UTf5Pjm+2X4kJmfWxBGBD
	 Jbn9MjcxyCFRTmMqcLwVNZjEWBllqAIllFz1R4mQcWFUbk0GX8f44lWI0NTu18y/Dk8kB
	 T/QDb/qWsewjMXP2ipTWKh4Zbc/c6QMtgdTnv6u7Meh3sa4Uc2fdSLW4+bFJd14n9GQuh
	 GEE9LBydra/tJvafk0mh1jn+aLcaLvPlTs9y+tehVkSQ+R1PfkFecvP4D+V/Qncpf7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XiWAIO4o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dL3gu4r2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187A3606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 187A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XiWAIO4o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dL3gu4r2
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBmj1837228
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:19:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=; b=XiWAIO4oKoRoCf6G
	q2Hw7kUz16rTbs9KdV83ImoylRz5vplV4VToEkEMtD8/bW5tf5/+dm0BLgQkeov3
	Ahq3PjO4pFzS+jdy3iLv2GWSUwd8SST9d3qmd6nqktt/HHlYmnMEYvCS3uilPhje
	xqLpJa9NhBGfySBM20ezxuX0uMLuUrki6HZ1qUIVsZtvly5z+eH6XVVPphkkiE7X
	g+MfQJr7G9ya6Ha+8D0CaAnNtBqgcKbuRNIDrieBGs2ID0EpTdUSPlE7aCBqTLZ3
	Mnx4CV9ECzGEXuxo6qXL+qLaWmyU1yJ58aEkrMP1h6zXt8JD6Ohb1f0kFzt6SZF0
	xhI6Bg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1uvq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:19:07 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56060db8da9so564111cf.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 01:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585545; x=1798190345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=;
        b=dL3gu4r2/oztRLYRZnbD+HF/T0HpFG1lkAQsXvQ7d/Z9j575SHgaIOfpg/U4UUfXvY
         a26Eznay9BN9laRpSbmHy9On+lYLJgScmEAlFPGUSJfY5WqpCe4QDh2W1c6WmflJPUPH
         BlBWxLb7JWN4yaT8GCSKBLWLCtV0ciMn3O8Ho5EMEgjK0Ep1yBoDy51DobZSem2Tmile
         Ahszwp2AnVp3UdVvE+ZopizTakghDjJ+HYQn0nYeqMG3dHU3gD1kk/dwyET9NgDBMX4p
         F9+j0TROWQRKM5BJncqNRKNFZWya/wn+6DvdDO8qDBr2TYrmpIwUtoJolBA1xzoZRpGp
         83gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585545; x=1798190345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=;
        b=hLKXaAiwKZmEYI2jzFKrMiO43zduG9XOXvkUDz+6qGur/WiT0t0hW12NRp9shKZ/bZ
         o5EI7YZZiayB+uDhz1yUtNntsOdqG4HMMZRIlEeLWgvEjFR2ZOPzu/EompFwgl9jOLUd
         S7noJjp3unzu6Qug2Ckc4yxa8SQNA1Jg+wcZwotpnx9Q3OVIqsJsnHRhI/QuWyZqzh1s
         OqAbSVSMuu4LVyS2yeOLgDBr8VGX/7vBGSyQ1dVi/yJIKZGXmq04V/fnBZmkI/r94Vhj
         zxxKVpQ5X0b+DZt3UbQWGSQs2mxW94JdcljzwLIkK/GCSV8wKrpZTfV5mppUIH3Tr2nm
         uClg==
X-Forwarded-Encrypted: i=1; AL+hErFoTZKjvEKLT6XbnvMxpdHeb7giH1r3oflY4Ypw/nRuELnQucu/zpCRdjtnBRe5aCmw49eqQP7Z2eg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf91J4S7x0zfosSulRSBN1P7O3KYfpAiAEH2VekEzUtoUS1EZI
	uKC15Pl3tQHNngX0+ZaoDIqajWpbD379UoTvM5LR0LeP7ELna47YcW8uo7Uy07JV6WkGwQf7RSg
	6ecXb0b07UOlUPhNi8wYQevnCfwU9Ls0ai4Bt4gZ30ta2slpxMw/KwyokUrNBt+k=
X-Gm-Gg: AZFdTZfxyczNaRd0SOm6Vm4wRrAKYuwkqYJ0uvijAmnw2GGZOtVDUqRdkJxYoH/Tdv3
	PRuHOI/sHO2L3r+n5qp5We3IEvEjuvgoLv7yCQPvMh12EzLjQJucYVzGn9xyKat6Ogn7nMYj831
	G7Sh4OOND8/qq+gTHqT303Onel9Nct3Uz2BwsP3WLZ+bUFgShdPj7mjw9TQcZLsjFAxyzuAimEk
	mkIhXYLdhf3kWsN/pvg7BWAyBPjxtC+GyV6SXs+RrUVBjOcbd5slZGRE83vkbzsVntXyAgkX9EF
	xjm5viwZ8Ly9mg1yGQ/YOF50O1jBLbamDZ85qnChhKyIRH07/JVEeLlbLhKRINEBUydPgY6C1Xo
	OrXdzbaZd3eS17HABk9LHvlcWXsWttwSvTw12cBdYLdb/AWKU1wB9VDlYcM8Dq9fXcIz7kZSvO5
	DpRgroVg==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr75176781cf.1.1797585545351;
        Fri, 18 Dec 2026 01:19:05 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr75176411cf.1.1797585544845;
        Fri, 18 Dec 2026 01:19:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb19desm242812166b.37.2026.12.18.01.19.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:19:04 -0800 (PST)
Message-ID: <686a9d8b-598f-43c9-8a34-e86a453fb9c2@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:19:02 +0100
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
Subject: Re: [PATCH v5 03/11] thunderbolt: Encapsulate router device type
 checks in switch.c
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
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
 <20261218061406.2269472-4-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-4-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24fa8b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=mpaa-ttXAAAA:8 a=nUA600qFW2n1PCYsR7EA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX3U5yApM9rSAh
 VmNmwwZYofFufpHGcDhGxxmmACi3loSy2wg4yoO2g0o+SgqUs+x7oEI4UcadbyDiNU+b5nJ77mm
 69H+ZFGVZM/Lj6Ae7rrym3dfA9MOpxEyjE7RRI443hhVVl5ynkodkL5GifVK0nRYP26xQuuchzM
 NaTSCI5Q/U63o6xoy5FGiF/Stcl/A4HrnWlKMoKxhF30QPgEPtWkWUGeHo8v4JU7MOsfwuBKAzV
 qEbDGIA6BlwconVNIBPDZIAVE24bf5oalkSv0q8gjwS53BuRcBlOGk5kw7EpLgCwuNnKXG4f42g
 N4wdBB9Rd2HgxbqSR59fYgyC7Wx+W/pDa2hE3ku9LAo1UpsRef7+JojDENz28chXDKn1th6RMan
 tzpv6gq7nOiI8oPqpZmPNCgb6DAC8YBjDK2baJuFF8QUczXE/e4i5MOWF3GjH0O3LuIaHoo2tiW
 bH0kL6qAC45KeUSH82A==
X-Proofpoint-ORIG-GUID: zhkB2uKzpl2Ad9eV2nY0vq3aP8j03PHq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXwR3mc8qBv/iu
 ZT/yaOTVCPuwxlSaBfqllCrd0DR1qTA7bxLdJLc/662MoTV3zwuesqpQd5ek2xF2zPZVqEo/5EV
 tadlfU+D9i4k+kxv0BfkNIoxJPdqPL0=
X-Proofpoint-GUID: zhkB2uKzpl2Ad9eV2nY0vq3aP8j03PHq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, tb_is_switch() and tb_to_switch() are inline functions in
> tb.h that directly inspect dev->type == &tb_switch_type. In addition,
> pci.c has an open-coded child router lookup in
> icl_nhi_is_device_connected() that calls tb_is_switch().
> 
> This directly exposes the internal struct device_type tb_switch_type to
> outside files. In preparation for modularizing PCIe NHI and ICM support
> into a separate module, make tb_switch_type static, and remove it from
> tb.h.
> 
> In addition, move the child device check from pci.c to switch.c as
> tb_switch_has_children(), and also account for connected XDomains.
> Without checking for XDomains, icl_nhi_suspend() would incorrectly assume
> no device is connected and force-power down the controller during suspend,
> breaking active peer-to-peer XDomain networking connections.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

My LLM points out that acpi.c still refers to tb_switch_type:

static struct acpi_dev_type tb_switch_acpi_dev_type = {
        .dev_type = &tb_switch_type,
        .find_companion = tb_acpi_switch_find_companion,
};

- this came around in November, are you on a recent base?

Konrad
