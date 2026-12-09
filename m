Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808502;
	b=BxlivzUp6L09DlQC7mckily2UFyY4sQIy0umD38D/pvCjLyE8YBRsARhK4FfLbJfWbeL
	 boR19lDndxRQsxhRt8pWfNvUWUMdker/BY5eUfs7xHPNt0rv+ekTDplvVNPxV60b3Sul5
	 iOtZjDkruFg00G28P9xkDQmYFHa4bx4qXm+HuDH0JiAaLzT1Vp9aOyvVIIky7wYacVB7Y
	 uWd9UI2n13G5eNvx70VdeB+MYN5ehchlvTB8PFawHsfbpW1hLFXuZfXmsG9+r2aPdPlZ3
	 lxxkZFMvQ1IUcp080ZbSDz5BbStWe1RWHtZrm5gAdq+gIO4JQgeHj3DteEvMSeSn5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=;
	b=nS0fF4tWa9kft8eO5fxkNPLuiPynA01z+cz0P/q9bVkGYdL7GxOSuTFj2K2mq5tIuIig
	 +3XaCyntJ9C6ldqfENzMBhEi4BS6bVpiheMXL7WHjBhWcaS2vI3GAAM4V+LskOrnetGRk
	 A6F4vwh+wmkvWHS6x2pL85KT+bhIwRQmequJTWCmFe8erbbAOuBgChr6WowQlx8aTsoj5
	 7yx5RcrXHDzsWi4zOJ5rUGAPD8BMKQcaOQSq5BBzeS40OLy1k718a7U174FCMk4BIhTHK
	 H25IboPp7W2QSD1WrDFLyi7aSln/N8x7m+Ru0TPKQxiUBfs2h7oJgc+IzY40KUjuxLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9bOdkTy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEUQZXn6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9C7606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 09:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9bOdkTy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEUQZXn6
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aKS9568928
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 09:28:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=; b=j9bOdkTysXcD8jyb
	+x7K0z9TvXnCePLXZdD1XoWoUCnrGDyYcRJCARRDjLPbxYLs4mDIaSOJsqtBxko0
	YYpYtWKfNfxklkuAz5B0/FnE7+ODyzqONxstrDOST7+txCduMVWmYp/0tqQl8yW1
	YfWJlKTpoaXvvc1C+nr0uZ4Y22aettX1NHyXBPx0/NKbJl63lRx+v9X8Bobd/AGC
	cdkijH+0APNwYuj1tGO74mh1hkLkMVEwMN0Kifqfb4XA6Jsmk6tuNK8VQTPmOXVt
	YGMBVvzk0oqXeweHsbE7yOrXg25CI4kBDnCEGc8hmeDRtRq5t79irr54fLeTn0+K
	bjHSTQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2njm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 09:28:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-550b1b21674so1381281cf.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 01:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808500; x=1797413300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=;
        b=dEUQZXn64Vg2a+tzSSrGSKdqnqWS0kc4otTJwX2NEwn8v3x0TXcE0madZs1JykywN9
         tTAPcK0e8U6t6vl7hg8neqWo6PCYw+PY4vroF06J+pbIwy1bVF8o6c9rta9LR0vhVaYL
         9z6gbh3ZtULwKyETZmLFLEMTXg72MKQU9poVenQoQXnJD5c9x/U18JFCFM1TnPuX6hBv
         4FxVqP9ItdLf/kCkqG16vaVxy52ifRMK26Ar9Oap6OJ+8LkbIuEqUqNgs3EK3SciSaks
         zNfnn/rlqcMr04BEosITaQ0JHkOzQe+zQr6Tb9Xvd6kd+boJO2GCjbaSLXxXOPXmQLdJ
         ElRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808500; x=1797413300;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=;
        b=zJZjUkDgwEbCv6Q55ggnZo/sxCkqdtbLRhS7jcYZEBZwffLwoWyaycU8zpPaEdQkV7
         zwTYE8aoykdDrjxDKLFQnbjb9kXZ+xNTdgN+JS1F1EqBVGnkXuoeCzxEy0KjzBR3GZWk
         ALVGdEQe2qAs0toVBbUF4fky0ZKyLCo/5UFxezMqpsq1ALpkTb9WAS+9tAmh/ibrUOWy
         z7OVRNxGijTL7Afmj1Wkd9u2r00HEGMNAnGA624bYSLNfEa2ClR/wndRsv/2vf475Chl
         ybouimyI+paRLeJ4gM5yGU4Dvj0BUuItZlgaqZoTcQEYuQqfNfXQBj3H/nJUyUOfMxHg
         FylQ==
X-Forwarded-Encrypted: i=1; AL+hErF3GIjZOshWcdGFH1/JhyNz+v6gGUO40pDPzi0tIlXK2NB4qcmTb1CjnarbVjHIPhQ1QhzDblEa5xQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xCoDRuIv7lDvShixCWfnBkGfPJvLY6lwsjTqeWOdG+x0t0DfQ
	XJ6u1zghQy3RUPpiCqbWm8esMelvcwIRR0ht97OtLClLLOxnz0ZPDviLG4rOq+KL5McAuVnDAlG
	2052m8lqx8C/KdZsNW0rk5+ZEEl70nXzwqsF+fEMOhsSHMvkJ8oQyCN8AIXiwL8U=
X-Gm-Gg: AZFdTZd5CsTuJ8xyXX+GfIB6Sw1vZ33DbUG7F+HVBwS0Ygi9dZBc6hgCiSMCUQ8OJPS
	6N1Ailc/aMw6cHrCdishbDdvbsZPIBmvHEqBuGgvWhwRVQD5X3nxhVMJcvUBEIUmQFWIzvTeE3l
	aaeIBvRxhiN10wbm2JdvCFJ3aCabAOXj1RO+YsFTeBwR4hvLnpsO/DEQD4GSz4bS2ppksu/RtbL
	KVfSQImxWeX2HcrQIdsdscSZHCog7jeC3+fpHxXKHY3fps3rlYEWjmGevKbxGDgREg/DQ7o3hS9
	oqgTw6GxZjL9LTn2G3QPq7il3d7wrnOlu1P/wIWjv6ctYP5dCxcbjiayHKB3UOoPxB4iZELNJSo
	WpNEqwr/kH5PcVJGMwsePiPNxW+YXi2AK3jBzZbKeEPosQfJeU/8fg8ApbRY0XQ42Ec5ylg==
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7875231cf.3.1796808499827;
        Wed, 09 Dec 2026 01:28:19 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7874971cf.3.1796808499180;
        Wed, 09 Dec 2026 01:28:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9984fsm59131866b.83.2026.12.09.01.28.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:28:18 -0800 (PST)
Message-ID: <613809af-317d-461d-98b7-4fa4cdd2b388@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:28:16 +0100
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
Subject: Re: [PATCH v4 07/14] thunderbolt: Move ICM mailbox functions to icm.c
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
 <20261205083342.4009278-8-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-8-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX4DToSFiB4LS3
 sah8YtIiDK9yDP5mFndo+Uu/JaHzrY6lOyoclvvep4IaOeVqhJXFqvQrrvd92GvmGoHhYUASOxl
 4Wn+11rC0VacXjPGLcNEjF3RvrhjXNn2WvKy2LHeSIHIq6ZeiP/r024BFR35Uh5iTt0Pfjh/LSO
 K1rRCMP3XrqATozGoUWRaKOMPLlEjYnxCYUGOO1GhM1TuvKOGhUjp8F/33libCBy75EUFDTWTxU
 XF2DizD/Mrtdn0wt8CFmEV0QmwyWYWfwoNI2isyVHq7fq7GVB2P0Dz8/Ush7rtVw0Zt7CjqTDLk
 HbN01V6nr3a4nzpB1Gr8kXO4tr1+xq7Y4OkwO5YG5I9FK5QKSccYHeRIbkdsv267BF0cTYZ3lWD
 jQM4N1v6CnnktQH3t3v87unPuCkbNzuKSKCl9LBmPpp5jcSwImg2MpHV9xyxneQw6hU5IiwSloF
 UNYbBdN5zAa21GLP6Uw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX+vUrMP/72HQV
 BzxdsJjgSBDQQ3XwbrmXO4+no9+sh/lU+jjw3bUzbhIg+pdmniF5tySG5eaxHJwjViZuYy/634p
 dxslcsG9lSP9cs0OUInmhNFLaMjoEz4=
X-Proofpoint-GUID: 3EUbP1lWZMeaW3I5-sngwWpCiB3tCBiT
X-Proofpoint-ORIG-GUID: 3EUbP1lWZMeaW3I5-sngwWpCiB3tCBiT
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b191f34 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=zt-FeQYFpbEuUI51LcEA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> In preparation for modularizing PCIe NHI and ICM support as a separate
> driver, clean up internal helper functions so that they do not need to
> be exported:

[...]

> +/**
> + * nhi_mailbox_cmd() - Send a command through NHI mailbox
> + * @nhi: Pointer to the NHI structure
> + * @cmd: Command to send
> + * @data: Data to be send with the command

Might as well fix the typo: send->sent while at it


> + *
> + * Sends mailbox command to the firmware running on NHI.
> + *
> + * Return: %0 on success, negative errno otherwise.
> + */
> +static int nhi_mailbox_cmd(struct tb_nhi *nhi, enum nhi_mailbox_cmd cmd, u32 data)

These functions are static to icm.c, but perhaps it would still be
good to swap out the prefix for icm_

otherwise lgtm

Konrad
