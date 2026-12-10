Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905175;
	b=x2Hj+7k2CSNI9yryfd6OTYj9YnZIUaWwadTQspJh8i6HDYg3ZHlqhzGSo+ubFa2bV0vN
	 a09qQxNwbYYYzfzRrW0IBX1sy+O+M5Y4j+Oj5NorXMYOb99q5d4tKUu3GXGPUpixXM4Am
	 n8P88CR8RYdq0SWfcjRqkf+Jm3HnxL1fY5jH2GqaTUgwJ7yQUfldLro7oTgq6IZXqd7QP
	 5wR1pIuNEpR+Lc6FUuvVjDKoSvEVm6fmPDRou9gvUZxXupLEPnAN6y/do/GHKAovJ3CAE
	 MBLLbqJRg7Ug7f2Kfu7rgaGwZJRtZI1zpQ1QP/HLrvf9zBQAVZWAUOMJv1KXWwXxc/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=;
	b=tiHmJDV5T5Jo5wvj5XfLaNnjrL8mkcwmg6rffhNgf3cJ6xEDizTXExSKzYxV2t/lvTW1
	 xGqMt6iXB7mrHLOfnCIRxxDv9E17H6EyyPdQbIV/Ef+C/kFdvPb/WMYJ2VF5YtJfYzFR5
	 lbWQUglD+76CuyZR54AIWSHYRWWJKiX4EhcigfpDD0O1qe8/7MAEShKMdNzwlFTM3nDNs
	 T3jdyQu36hGz/C+jdDPCwPWXrO/gW36s8V6/Nhziurp+a1LyF6/xPcITTDRiMHuApDsJj
	 9QqPWr/2I/4DvLygap8zyGTEGbsjhpkjA95RhWGY6L3o9OhZKiDrWqingTLJOvfIXXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kipAgENa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BSA8M5Tj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92A7606A335
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 12:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D92A7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kipAgENa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BSA8M5Tj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABtnQH3135545
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 12:19:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=; b=kipAgENaISJLSI5Z
	vxHyuuwLegpMeWPTz1CDY4hSLInP129f7py0HXtpe2W+O84dPcsxl5ehqlDLVzKZ
	kcPFvNkgEP1cnOr6zLB+vum/B1WsaMW63VacbMHzUb4IZfKFFPRPgM0Lg5aI5Kck
	kAL1Zk6pQf5r2vWpu8rJ0nSauBQZcA8xt8kftj5hWnnhfNqv3DwH+3pfIWkezMHS
	BaUPKbAsosAwLgl4d4RR6g/Le9bvjtaEwT2ESY6FKWbwkbR/hV5Re6iUzkWqio4t
	QnsC7birU4zwBkN+l2kl7QKu2E/45jvA/gPh1t1a7B9QBxn2wg+rg5/96Byxy6vc
	vIQO3w==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb5243be-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 12:19:33 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990758837bdso23197241.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 04:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905173; x=1797509973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=;
        b=BSA8M5TjgNoQU1Akb4rHoLa9sGZ/q2QXpP1UmGy2+ELRynRBGXBJzsQr7PyeXtTj1q
         g7K2MJJ4k2FARAfC7k/uek/65Pz+PuCyU6k43qraz6ahkW1YhTVakhXPuhQNtdUgNOnm
         A03oDTc7ah1e7Vt8BU0eIgIaIsd5sJJEezxpVDilk9X/4z662U+xSZjMzvraJGleGqSd
         Pvn4FapE5FXECraGkk201iHx9TodK+OKSC5CUkzyyKFv3ZZVS15I4nT4Pi0NeSwk+P75
         eZYT7mzlBO3e8559G/dCMTPFfH17sGAtF/seiho1HP36NxlMCDfomm8gT1e4wVXUhMlo
         ezKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905173; x=1797509973;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=;
        b=dSEdWLHh9xwvsDEwDxr1gqOzhBIju6/cViI/vuGRRKiL/ex7zaYaVpHqu/Q1JS54PC
         ZxXh+T0R31o22aK69eq2r/9KlJap2yWU8BzfDnsQqjshmKQdask6Hw3epl5Psbk5dBHk
         aeZdAzjGULem19yScQcjfscsITXrk1J8syG2AtFb1hUDxFpVvYrFKhHLXzZuiJe37p4a
         nXBfu6sfYVBwLIAmIhCnQgWQP0CjLBzDEUIbx/WZSKXHKcf7e7wuv0V+3Z30xJZjQ0AD
         BUt/4iXgMpQvOuTpvKQv/hTd3msIbo1S67cdDpPa8D6vkRIl2Ip+Uc2mtyKVhOPISuYr
         rkDg==
X-Forwarded-Encrypted: i=1; AL+hErGWJrY0f2zXJvJIoLu27zhXvRyYPKvTf7JwNPQlpI4JmthDSX2flI1ffbPlYDe+jHvkhJoTrMmXeZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyytummktWOkmu6PfML+jscEg1ad1gMvUaFaTDI1RQzO4CKNXq
	x07MZ+XziArbxMdsd1WxSy8nZ3Zl0jwk0MKLfZ61afzOhuKGJBa58uR+L2oiRxgc7MZAjsVvHSr
	yO0R/EjzahQrgQXnaNCYCaO1EqIv+J11dSFqGRHYcAVHIetIgXy49YgVULWRAUc8=
X-Gm-Gg: AZFdTZdtZNBH0n2f+SihwEGBRFUwoApDQIJHVnPYT9RMNPz+ilKw+dLs8tlqpAuaU+L
	NvBU7/TLjj9LkgfiLnkDXV1fNoOQxw1SK+keD8ap+3s5CS/cQwvDrGDV+veN0jDZjKcohnJGAsQ
	JU+NRmDkO45wPUf1Za3dYI+6quJESHjeT2DWkfAFmfp07ANvbnsYRc9WWuMKEassED1nIyImkNR
	Pa4cLApJd4KHnDsyybACIlxMl5w4Du3XqQ1fHPMZy652DUBvDHvVHcUF3NN7hK3gnNsQQpEeMxT
	xl1JahOadruYwqvrDmKWoMqs2zHOAvYJuP8HbJfGn/nWeMt2Tg7roBfP4E5YO4iS18MWkkBl9Ws
	E8cX1P0njaVgJ5iIFuI7Gi2P/Jlqz+9v1lnEekJhdqXJnphL7jqfffzM4hJFDRdprJ7XTqUs=
X-Received: by 2002:a05:6102:6fc3:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db5018cae9mr3042959137.3.1796905173020;
        Thu, 10 Dec 2026 04:19:33 -0800 (PST)
X-Received: by 2002:a05:6102:6fc3:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db5018cae9mr3042936137.3.1796905172537;
        Thu, 10 Dec 2026 04:19:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm183145466b.22.2026.12.10.04.19.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:19:31 -0800 (PST)
Message-ID: <00a3e05d-eefd-4fda-89b6-36b6148fff5e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:19:29 +0100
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
Subject: Re: [PATCH v4 06/14] thunderbolt: Consolidate domain and NHI teardown
 into tb_nhi_remove()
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
 <20261205083342.4009278-7-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-7-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hNXjlBdzYis4jZE5_Uhi_vR3Ff6iPkk5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfXwJcAgL8m649y
 ujpYnMann0Ozm+Kv7o47An3yq2ezz6sZyFuwYzzMCEnrcmUxTAiMX0T/zL6Sbx6oGveQm38ULBj
 2t9nJs6m9g1O+P+6VteDV/uoDMtkewfVan4S9nvR1Z02IGQboOCQVrQMAdh+gy4Igx+6Ie/QlUv
 2yXoYGScVuCPEv32DNMJc/Q9+qVwyYFzTXwKRGby4YDdM9UM/+5z8AhjceMQ2nj2RUcoU9JBUV/
 8oABher9+POuTDN5i/AZYOGWmh8XWjs7xNEa3WPfuog1sk4JscOxQEijbEJXo7Axb/zeouTIGhh
 s4cJIA3lkxzcz/s8mwR8aLcExS8hQsRhLdC4C/bfTtdRQ90zFe2mHMlZ9t8t1PvuKp4wEjhk0OK
 sePkv+t9ze/8Ldx93ojejpLJ6hlSDszSStMipI9mSteH4Ub2SmmBc6ANf1k4Hn2P15ZJOb+s8PX
 NCLE9XtTzyQedZHOV5Q==
X-Proofpoint-ORIG-GUID: hNXjlBdzYis4jZE5_Uhi_vR3Ff6iPkk5
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a98d5 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=mpaa-ttXAAAA:8 a=z8MidYAX7OwNVtnhFbUA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX0tKimKz7noE2
 ZYQ4Hsy+7mQCiJhUxz+wEil912G9DG+85y18JOAcu9Ak1yfVo3vDQsELA4oRgVHWe+0AX2XIsZD
 ylA/rna0k9MZMF1gP4/nBKkcDE/MWaQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100048

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Currently, the remove and shutdown paths in pci.c manually do several
> core teardown steps which breaks abstraction symmetry with tb_nhi_probe()
> and exposes internal teardown primitives (tb_domain_remove, nhi_shutdown)
> across file and module boundaries.
> 
> Consolidate this teardown sequence into a symmetric tb_nhi_remove()
> helper in nhi.c, and make nhi_shutdown() static to nhi.c. Backend bus
> drivers (PCI and platform) only need to handle their bus-specific power
> management before calling tb_nhi_remove().
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Sashiko has some concerns:


> @@ -568,21 +568,11 @@ static void nhi_pci_do_remove(struct pci_dev *pdev, bool reset)
>  	struct tb *tb = pci_get_drvdata(pdev);
>  	struct tb_nhi *nhi = tb->nhi;
>  
> -	/*
> -	 * On system shutdown/reboot force a host router reset so the
> -	 * connection manager asserts DPR on connected Thunderbolt 3 devices
> -	 * before the router tree is removed (see tb_stop()).
> -	 */
> -	if (reset)
> -		nhi->host_reset = true;
> -
> -	pm_runtime_get_sync(&pdev->dev);
> -	pm_runtime_dont_use_autosuspend(&pdev->dev);
> +	/* Restore PCI device to forbid state */
>  	pm_runtime_forbid(&pdev->dev);
>  
> -	tb_domain_remove(tb);
> -	wait_for_completion(&nhi->domain_released);
> -	nhi_shutdown(nhi);
> +	tb_nhi_remove(nhi, reset);
> +
>  	nhi_pci_release_msi(nhi_to_pci(nhi));
>  }

Should pm_runtime_allow() also move into nhi_pci_probe() now that
pm_runtime_forbid() stays in nhi_pci_do_remove()?

PCI devices start forbidden in pci_pm_init(), while non-PCI devices start
allowed.  Leaving pm_runtime_allow(dev) in tb_nhi_probe() silently
overrides userspace power/control=on on platform NHI devices (commit
"thunderbolt: Add platform NHI driver"), allowing runtime suspend.

Also, tb_nhi_remove() takes an unbalanced pm_runtime_get_sync(dev), so
callers must keep runtime PM enabled on entry and drop the reference
afterwards.  That contract is undocumented in kernel-doc and contradicts
the commit message saying backends only handle PM before tb_nhi_remove().

Konrad
