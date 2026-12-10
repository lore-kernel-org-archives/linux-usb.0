Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912061;
	b=t1d4KDoR/87JawxX5HdMsp4mMCIOZDNGFS+K9L4DQON90ZVyuCb8N27QKflTHn0+ZYgt
	 4Anmt0hDN/wwB9GtjNMNCdnhWCulh4DCWEU+Vt5t+5wwUj2WPulDfrt4mgcjavsBOKYmd
	 rMWfbHyoh6KKgovXQmiEsVA8fdg6qiMD4lXyTWaGkVPh+61Uc7l/014YLnkarexuHVM5J
	 EyxFgpE3469styx1HiuRksv4pwJDcDinFMLR9EMsTV67uIF+fG9IdidGue+71RVv1lLKY
	 hMfr4Q/xFFDl+nqEJLPcpQyZGj/+vMNaCV/BpnJ5EZTQX5+9mrip0QbNE55Vepip1GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A/CVnjfx6V2fZtu9N/g9n1uuIpNWCEWI2LzO4bu6NX8=;
	b=yRs4hy/hiBGTZs3CljWluLmK21FcvT9LZcbcePrfFg3aIk1eq4htIxwagmcWdRREbkoP
	 BDs41MWBysk/ju5XKY0PX7LOxrUMdnxikn6M+T0Wj7M1uIkckAIsnS6hTzUL6fxp10SpA
	 Q5rhknFo/ZeF+5aTi7aNVsFyWI/k3KooDOOWMjWY93g+dHLQdvuEGDKiidozSwgfbamQl
	 FepYu09F04iCGwDqnXrhF2VzXCLD9A3/ABr+X36Aon9ARI5j4yTfDXjpsOd8YytxLlwhK
	 T63IPNS4zYS/LE2ObG/HYURvleJWL1RYfRSJC46j/sinW9XWPGc8gtinFbez2Ot5/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kytWNv7D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YA6zgNH/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D95606A334
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D95606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kytWNv7D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YA6zgNH/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADU83t1282577
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:14:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A/CVnjfx6V2fZtu9N/g9n1uuIpNWCEWI2LzO4bu6NX8=; b=kytWNv7DTQKyThvL
	ZVZMbnOIo6Y7pXYysjjCV03d7RD++3LCoW2zoIi+bJqzQNcZ+BdwPesVgOIgd9K4
	BuvZG2Uk+JCxIfT6tIYDaD2Z9SJzzOurS+DmZ4LNNsuaLZh9prg25aMLUjSLnq9v
	8+zG7HKvEnHgYZJ9w0hfDUGoprSnaK3c6KVE4263rpVDv1aKTHq9JzsJ4Ds+IOyP
	wob7wkUDwwwklH4snhwd1DZOf4Xd4vO1McY945Sz2UK4cDeJcRXehgBM02P0KP5n
	qFeqwEutzMhU8HaCoqRh85qi6OMU0nrMiTW5KHgSS6N2y7IPJuzDqK0h5ct073Qw
	PL50Zw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1685jj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:14:20 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921de0e4f44so5071926d6.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796912060; x=1797516860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/CVnjfx6V2fZtu9N/g9n1uuIpNWCEWI2LzO4bu6NX8=;
        b=YA6zgNH/aGetnd8uAvuP5sZgW9dyfeZyPMx/Nn8l5UPy0T4voDAvg3G2zNi44p6EoK
         0aIt2w0CAxwisBrFfHg8vtJwZKkxQDhVIULrx+FVXOWbNSkPAbpb1YLkwkZKhr7h5ug3
         KcqW/TERF1DDOx8CpEVqnjLexMsjGUqyAxAkvATfoaGtb58ubQ2opUiFXeU5W6HpKujZ
         7ep2k+esTTxsrOvQGYY8qlSqk/D6/bGP4gj3z/pK0ZT7t++L20SzCzg5nkat/7hcHcn1
         sGS4zE0W96mX5SBLrvFFyd0W9Nce3F79/duCq+RMl1LSzZckj7UKJipW+Ktw5pDgtkB/
         Cuwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912060; x=1797516860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/CVnjfx6V2fZtu9N/g9n1uuIpNWCEWI2LzO4bu6NX8=;
        b=PRLd4vvo3eHGgEwluADu7GzB+5htxYxPYDL3UA/HlcHKtPY/r1GI76PLsEeSOoVea8
         gjt1fra5Q9MPJu+mEVuzmAO74pC1z0qB1Ked23boaN5yE31tHXmr1zojUiZSX/Yeq+Iv
         IEGb1BE/OXrzGAogTVGtOEbYYUYbl1Q2Vt6ez1o+/iQdbTcqxsOZfkVoY8SkUmrUshiE
         kH7S3rfndW+nx4tGmwUX4VQS6nN5oPMbU0W874TlzRO2MMFfGk+KSAoez9LeIzCDGSoI
         8MddHnjT9yvmjEPfB6cbGdDfH/KZSJJ2OQ+Q4Nx6doS/vL6vwWJqwFRLkhZJ4ZDaiBBe
         zsoQ==
X-Forwarded-Encrypted: i=1; AL+hErGemUe0KgBiEieSOaKVIn2Fwa0XOJ6tFnDjdDfBwg0bvtzEEfzLYPH/91niPUr3B6fRIyOe5683rPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE78A5yIrldVCvfkVynTpxtW1BwZW4zGtnB0OlZkSIZ8KjEl38c
	yuldCTcn4xmat3XB6/ZC3LYbPrrztZiK6K4OxZHQ7M93js/780aCCzu6vRFWdhrFlbGemj7N9u2
	aDXtjnh/SOrjHVY/N1oPKvyQzYYqsy0yc+dq+G9Vst3VPnzR5ShL88G/WotPV+Ic=
X-Gm-Gg: AZFdTZf58XN1atGhQRxgJqa6npq8gOQNcH+2ww3lvQnhXk4Q4hVJ5WJ35DMJlgHkPEw
	qz/OE1AB9rUaRKn7HIPDaSHCUarYmYQFWqmkZ8MmmUFU+GmR6tzMlWLxa/FpZ1yy5IVfRLCfMEo
	Vfd6Xit2R67HuI7tlDAccl3qpUX5FSP1OxivZXK4CGlaSezDNwnajZTkkazqa0uRlu2GFVa7hCm
	Bkm10qsu1YE6dWRkYpjfsq47xqBGumw9sDJsjH0R0dKm6vpegryfc/hsf5ZTVuMVG7O5Eqp8KLE
	08ijoEOx4/zI5DIA6fnv3z2WijSHKrdmDtDBCbreHUwB4coJt5NpblguFVIvbAWfFA/evQdaJtL
	vtwKY5YCW0ebRK0iSiTSi+KA1hI6Y2v0mp70gMsqQaJ7Saj/fJbxBQQMQcHm1npIA+Tsi9u8=
X-Received: by 2002:a05:6214:6183:20b0:923:c6e1:52be with SMTP id 6a1803df08f44-923c6e158fdmr78420846d6.2.1796912059441;
        Thu, 10 Dec 2026 06:14:19 -0800 (PST)
X-Received: by 2002:a05:6214:6183:20b0:923:c6e1:52be with SMTP id 6a1803df08f44-923c6e158fdmr78420296d6.2.1796912058786;
        Thu, 10 Dec 2026 06:14:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743736sm11445561fa.2.2026.12.10.06.14.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:14:17 -0800 (PST)
Message-ID: <6d6ea70c-b973-475b-9444-450d4109dca8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:14:17 +0100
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
Subject: Re: [PATCH] Revert "usb: dwc3: Resend full Data Packet for
 non-compliant USB3.1 devices"
To: Marek Szyprowski <m.szyprowski@samsung.com>, linux-usb@vger.kernel.org
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <CGME20261208094540eucas1p13631b530277964bfb9c47c8b38ed8ba5@eucas1p1.samsung.com>
 <20261208094516.1347828-1-m.szyprowski@samsung.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208094516.1347828-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NiBTYWx0ZWRfX+fPO46NHNFwy
 yaMZbXqghVueFxo6k66A5Bullfg/q36uM5wYe9lAtR8yNEKb1mRklMMmyocU0aqC/m4vVDx2YUL
 ktU7SNuuqQKSOrMjB2XdvR0iwHChIQA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NiBTYWx0ZWRfX9yoYCjgWt7/O
 zV7EvKyAP5odc7ilYX4M+/hQ52YBqIir08hFLbst85O4DT068+V54l4R2k2CCliEGE46KwTBEZ0
 lVbdicbuSCxAyQmC3zVe324ySu5N7jAbUT9VgTWGxTTli6OfeLAeztZIuIMlaBJJr821tW6wEBU
 xR835CliXiCn6pnLavHtC+e+dEFr8zxD2hGfK0qRX35UC/QMtdz0TexdaOjo+o/NUIDo0hNaIep
 MWEPx6Tie6Q547nBuIroDjWED0HCqiaa7keSqPmHybB4FpgY5QbF3b9yGZFMoQN8n+yDbMaCKCw
 36lDJPbbE3ZHWpRMAJC2gAq7PfF43zkCmPFP5cB5TM3SII0UzDNX9x67/ZO9iOO3e7QUkC5RvI2
 /mXyH6VMPkoglePvyWTPafu+XcJP3rdUAfhonq5Rf8I0eUOj9YZuvzbAJS/VpYMcyINXBQL+Fjk
 to5QNvONxunvjwQL3xg==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ab3bc cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=hD80L64hAAAA:8 a=EUspDBNiAAAA:8 a=y_eXNKFQMB034M2s1PYA:9
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: T8NYkKTG_5rE5vYmS0a4iWewpXzcAr9Z
X-Proofpoint-ORIG-GUID: T8NYkKTG_5rE5vYmS0a4iWewpXzcAr9Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100056

On 12/8/26 10:45 AM, Marek Szyprowski wrote:
> On SM8250 the DWC3 node has reg = <0 0x0a600000 0 0xcd00>, while the
> DWC3_LLINKDBGCTRL(0) is 0xd058, past the end of that mapping, what
> causes the following access fault on Qualcomm RB5 board:
> 
>   Unable to handle kernel paging request at virtual address ffff8000809de058
>     FSC = 0x07: level 3 translation fault
>   Internal error: Oops: 0000000096000007 [#1]  SMP
>   Workqueue: events_unbound deferred_probe_work_func
>   pc : dwc3_readl+0x30/0x198
>   lr : dwc3_core_init+0xb90/0x1148
>   x1 : 000000000000d058   (offset passed to dwc3_readl)
>   Call trace:
>    dwc3_readl+0x30/0x198 (P)
>    dwc3_core_init+0xb90/0x1148
>    dwc3_core_probe+0xd10/0x1764
>    dwc3_probe+0x78/0xc8
>    platform_probe+0x5c/0x9c
>    ...
> 
> This reverts commit 1a6a25d7e0121d611c536276034c81073245c258.
> 
> Fixes: 1a6a25d7e012 ("usb: dwc3: Resend full Data Packet for non-compliant USB3.1 devices")
> Closes: https://lore.kernel.org/all/97c447d3-0577-467f-bc38-7417d0909623@samsung.com/
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
