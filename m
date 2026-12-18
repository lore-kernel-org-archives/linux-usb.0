Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585366;
	b=wnmDHNv0wGFBsP2uv7LopB8f3X6w2woc4/oVoayPPtz8cc3hVxNZEOMTK4f81SyN9UKD
	 hJX8MCwOPPFD7fome7KrDXffNsnSlOvGL8IPJayguG4x7fPESzS120ASEzIBEPxenfOKA
	 InUfeWMMQasP6f9CScBKVBXx8XFU9441IgNoUjr3DFJXZTIcEwts0EDsXPMNcEOgyunSq
	 D0z8tgtgO8MR2W2ia1ppFdhO1um1D6WVElOC6mq2TeQ2O/Bu8Am8AQ5rmKnhHnw17Qx8v
	 +IEHNEKkixl5PmAUYiCXlJG/1a4//K23uWIWx2Cb2RmmOb3EhsQCdtLy2OJEZeWczpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=;
	b=HC1ziIQNGt7JGFZERHjmi41gCCdDJzkThma1oPnYIIhsaEU5LKVtGzaeiSiLN/fkNiFz
	 jWAg5Ru5i0cTSPoLL8fwd0Gm6H0sPba8yv8f9umzW2pauQzociIIu+6g5Z0LuaOY7beU+
	 AaeJmCewqjbrjYBoGScJyUe5SAB9HLBb3y0ydkk0W5HpWoRsp2D/VtgOc/QyJwyW77m0o
	 y006ObCdQsyxkmIv0KY3r51lH9mRXC/iCWaA6Y4zSD2QrdrBlf7rznO97IKRRRLEizVw+
	 /SkmYC00+Psr0dowsZFGZzHSgfjDCZBTF+AGvOieKGf//8AOyyuomeNga4jr1khGasQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lI3m+g7m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCN+fj7q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F047E606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F047E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lI3m+g7m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCN+fj7q
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pwtt1470340
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=; b=lI3m+g7m50wVZBE6
	OBWI3bfzwNT9e6PxsT0pD2HmBKmtTKQxgTt/wntTvJAr8KHCW5jazTzl2BZv5EN6
	NFJYBzX6Ey87AuROINXaq5ju/Zi/lZuLs/6+diKwMFsV9K+4lh91uqjxvhuIzeFB
	ES/lSABiUPhjhNi2eBTVruOsCmh8TiOiLfCrXbeMKc754jLhRkT6shexFj8FRoQl
	kTxigOX3gAzmpsLMoQrzf8gKnV2hxW+GqhnBdXtfxflfdU57Tvlvm/6juiIwOyza
	lChlD8KCsY9v3tB0wgJT2FIhjQ6fFl4sk0tkHfjBoz4zekRS3Yt5kx52n0vIS0Zk
	fkEJvA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59hk3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:16:05 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602cdecf95so4140221cf.2
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 01:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585364; x=1798190164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=;
        b=SCN+fj7quLEj0XJNnTg09UVgMrqiJsE9/Bd/4EVQcRtJ35r795wz/lMiIr4CvoYwZU
         8s38y/6AP1kMGL9O/s618sItlcm/9A0RRInFpRvvPJlPewadZBfQhpowoVyq04IA4e3Y
         VifRIYC7K+2OmnEvoUm/ZNVYE2bSpOvDX6B6SVeDosF/rSOSNRARKxNMOHr/EWxEdROo
         gy4AsB03TVROFjHrDXG/nA9RWqR8SwjDFRRzvul+WqLQQ7TvWSCCqcFVKpvOJPScm0B8
         voMpJiGaFtrsODMNws590ZWaaFg+ZEUFIRvUXGwPt5gT9UF/wPsDGJS83fuhmpE4baFs
         fwtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585364; x=1798190164;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=;
        b=GJhyl5gjTmJHEiS1akryl/i1HXY9vaDoT3fhI3JRYuhMtTZ1jZOM9faQEbE6lt5EpN
         cNe3BiQnDyO4tP3yELjApRjNYY+6Tja2XyEI95+Ova1AahJjcASZIN/fASq2kWL7hs9n
         +i88bvVHOrUlZDvZirPpzWWYG5nGgOGAThWuyJVAkxGqaFEzgMZy/VSg6vCA7ktBqdgO
         fNeNhflro4SRA5I/OjUHnYnOJ1z34T921GLWNOdNV2bN/DX3qb+XANh8e5lZ9KK7Y/e4
         4hwzVRgMjnz1tMlp8tN/R066pW/qtl5hQFTO7qI98zqaEm9kJpAfLet4dyksBP40b74s
         Pz+A==
X-Forwarded-Encrypted: i=1; AL+hErEFnSIOhlRNyL4yZtGNxtDJVXpS3fUwlyZ4mjTR3926cLkd0I/2CFQeULenlgZ5FzB5dud2VAazVHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSpADq+ThL9I5VuDg4yIaISBwdwDfkElgvu0OxNlra0Ko1gD/7
	UUoM77jMBaqTUF49ME5A39ve8Pe4x28SF6l3YcUsLftpsF9ITloiOixHJ0dXpWrWMk98cxgAjs1
	riVuEu3j6IAecmzu+glPuMSKS2m0flrV3SBR3vvyry0n0Elc0JLpP771WLj7lBOs=
X-Gm-Gg: AZFdTZd4YQ3f/K2gG7181mcMFDt68iuv/SW1ixXgbbMu9tvtpsl8V9tw5AI7aDFX+Sn
	fF+1ogunzdvzqDOyjLmnKz2bYD/Jr1zoI97/KlojeTUDgN4I9YW/KPWxgDt1Hkc/4ZeHZ5KmWW8
	bDwxjPxDZ5Zyzi8K6pVMJzEQFSlkrvogLyq79FDgJciRSuJdZlOs2edMS4HQ4kZrEz/O6fAOB2f
	zgjz+9aWe656q8nY7OSo0mNKhNJ7b25xhVbfuOvwqCW++rEQuSxoiUMa573zsXr5IIo94TKXiWN
	6BL69HKsG7HVIcByHS86Q37wiH4YFIJOcdwxVDF8ifBYEw7D8er8oD5IhmXJ4GzHkxtj+ZYWoij
	jfqYuQR2dwXEd6Jm4zDl7YQrFWaP8SNQTMO5J9u/EANF9mYC5qpZSlYWdJxtww67Mra0RL1xoAx
	+FtMGkOw==
X-Received: by 2002:a05:622a:a8c1:10b0:560:25fb:d98a with SMTP id d75a77b69052e-56050881af6mr78482311cf.2.1797585364192;
        Fri, 18 Dec 2026 01:16:04 -0800 (PST)
X-Received: by 2002:a05:622a:a8c1:10b0:560:25fb:d98a with SMTP id d75a77b69052e-56050881af6mr78482011cf.2.1797585363829;
        Fri, 18 Dec 2026 01:16:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb55f0f2adsm1457104a12.32.2026.12.18.01.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:16:02 -0800 (PST)
Message-ID: <6e6bcafe-8b62-4844-adc3-86e0d1f42b46@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:15:58 +0100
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
Subject: Re: [PATCH v5 02/11] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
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
 <20261218061406.2269472-3-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-3-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX9+y77AE+Acvl
 KUOOJ8sjdRrnF1E+tMkDIetYckIGaSeelXW8CmClfKmuEKVm1iqZKL4RbtyJNrjNUcCY5bvSq3V
 5o9GThet1ULDy9x+CR8pXb0NhoBggW84RcQTXL8b9yRFY6oO+wlyydnXjB8WBdPlMhZgDeKbK5E
 UgTrrXhb6IIUbsLHdx3zVRYoLhkValfbZIkFFYWdvx0Oh94VnC2QPvU/AtIKeXAozB94zCPhODP
 TiObbvsw1CaKAbQDQUGM8nlP0Okm8tDNusA9Ubuz75gHYeNgXbBfBqzUB/Od33PGMXdr1r+grr9
 1IvOhuYt6b9SsCwTGtvwLeTbs0o8RIFsrrtMLcLJw5m6qiweB5ZFknjD3g11xYww8NrY3roaOI5
 Dd2UnXNeQ213/ydTteS8cw8vOXNnwbJIyfRfXO4O/XNOpPlVksxu0/QV15uJVGfZ8oNSu1h8Z+v
 iQLDBIF5LcKAP3dlBdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX9X04Jui6xjMf
 St+oJaIfZ0Ny2vhg7SvN9AQFE5r/L9/mGvtxxtmRkzb6p68QvHIafSOgOHj+X2JTkAVuzggH2nk
 YW1OZAh+pJjt429zC5sdXBmCM4hNfD4=
X-Proofpoint-ORIG-GUID: aSrfALzcoTB-NbjlJKsRitTDLauLHwUr
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24f9d5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=tT3uqtBeoT4Dnah8c6wA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: aSrfALzcoTB-NbjlJKsRitTDLauLHwUr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, the primary interrupt request and work initialization are
> handled inside the backend PCIe driver (pci.c), requiring nhi_msi(),
> nhi_interrupt_work(), and nhi_disable_interrupts() to be exposed in
> nhi.h, and requiring struct tb_nhi_ops to provide an .init_interrupts
> hook.
> 
> Since the interrupt work and ISR only interact with NHI core rings and
> locks, they can be made entirely private to nhi.c. Backend drivers only
> need to discover and provide the IRQ number in struct tb_nhi.
> 
> Move the non-MSI-X interrupt handling into the NHI core, drop the
> .init_interrupts callback from struct tb_nhi_ops, and clean up the
> declarations in nhi.h.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

[...]

> -	res = nhi->ops->init_interrupts(nhi);
> -	if (res)
> -		return dev_err_probe(dev, res, "cannot enable interrupts, aborting\n");
> +	if (nhi->irq > 0) {
> +		res = devm_request_irq(dev, nhi->irq, nhi_isr, IRQF_NO_SUSPEND,
> +				       "thunderbolt", nhi);
> +		if (res)
> +			return res;

Nit: this is now silent

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

