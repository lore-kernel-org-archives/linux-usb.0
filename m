Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905259;
	b=ztVasp9zpGYjqEnpUJ04ZJuXUD+1MrBQdKYfTf8bwkFu1Uc7NI71f1I0uQ1QwLQiVmZC
	 90IwGGb+THqk4P7ukpDQvE/6abhwkycsCnKUUe+y2vLTlHZfdiB6cPmmnmDEqbF/lzITB
	 Ckor/i39Dc8VvUGoYr6xtvHTS8qB5BGRZ+QGS3E7auOzUUKOf2bUSxd8qWKX/upJq93gf
	 UO7CFNMd9qXvuD3GDedCI6eS1IJ/jPif5+5oMXCyfiDxFlPHR3sBVsJ8LhQDSNwHsR0PQ
	 2qT3Qat6xdqu5VhgmlXCO/abIjMHoVskMM44+fTlNm/U+s0NVpqWRZyM0N6h1qvBDFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=;
	b=lyUgMzXAXYeNwRPw78f6KbOFMCGe4fBzpiuF0jtU7GJeOqKEt9+ItfmiO5C1PjUSDxuk
	 uJJc+2vyZd4aBoQCrvx3v4FHqrdfAQGSKfBwb0op1heSz/sn1rZa9bam2Bmkv4hPgBQEK
	 UldiKOw98Yup5y0szN9GF51cpdQB87R9UmpDLCYRLDMwr6x3XMpGHro1O2s3Bd4Ex2LuX
	 D2GB/89MAWrTurT9qOmN+yRHLdtMm4kLgASW2lS8BXqau0OZt++O/teuw4R+/R2YV7yfq
	 sPgceQ4GV7MMm+WYkpE2A5H8OCakEtjwh1rkIBTMm7HpiR9inrvsK9PVM0r9Sy0hzJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcH8s6je;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="N/a/gSK5";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5806F606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 12:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5806F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcH8s6je;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N/a/gSK5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8hfJ1513402
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 12:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=; b=CcH8s6jeBw9I42Nq
	5tkXSpyJZf4rYizGczuvHVyxeg91kvLE4TOf4z9STrfgdMqloq1NM79ByOI4qU3r
	8JetVkxjqcEOoLmr/P2PJ5ZezdEWOwNHaKPjFtVolVwrTZU7TLnPcZYy0XbHPBnS
	QMG8iSp/H2IXGlmVJc451l8HsJCRjsfOoeGe63m609kxjRTB+QuVQhNG3ztcvzU7
	xiEyZqlhsK4OVprPebSpERVJe5HXAQaAFYdjEW/4Jz+BoJrg95GAW6LI0w0pEBEO
	0v3kqA7zRupCqWWsc2TPKOXyXcSZnezcXMTacETXZIV8t7j6l2UDyMZcklbbkRT2
	ZUtoVQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3px0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 12:20:58 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949664eec1fso49323685a.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 04:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905257; x=1797510057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=;
        b=N/a/gSK5uJ5hCWuK69MJBVM1jXPbNJLr0dTVoQdHVKlpkNowrYJAw7qFtfL1+3wSyP
         gejA24DoxwSH+83eTzvp7huJEMLdXB7EMuwmd23PC5eJWCM9hVBp2NCnZuhGJrySuYsG
         Lf0kzSwxXfLZ4UHMsTViIXu1y0OxX+nSBWo40UYcvs6NY8XWT8lyiRnwIgZpmX29QZCT
         Miyn3OLFVcSwkyJomr2YemDsUNSjgiSgsnqrDk86yLpD4iiL6Lam5DAKpX1SDiR5rYX4
         V4y3drA8GAca6Cv/qI/Gd04/uKIe4EZRZEh6+XU75J3ZgjI6rVMjj5/UyHKZyTH4B8pv
         V33g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905257; x=1797510057;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=;
        b=b3Pf+NQZxpq4yDUoOAy15Fq2w/9QzazG/MYmbB4X5e+YikJlEPuzjc6CvrrycDV+gN
         /sE8du22A7/QQioub8nNb1vPDp29QIPPR+fQHm4NVFdr1gXY6nl9ZC10Uze4DjqJ9htL
         t4OTfv7iL/GVvBttbiuNSWgYJkM5ON8uanYark2eLBAQhpcAkHO0hudSZJty7YPOPkMT
         AJOwIatSm9rg7SkLSDAXlqCEGQd1raI18Ij3A+/drcN0XEhsU/K71CMrr3183/DZ7pWi
         DayRn4nxoKjk65Ef5qQJSFbjDSdYGcn3gzbgDkPL78rMdsJA+wWKTSQf9aUOoUl0Iq7U
         i9ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGPStUzT8x4ISg8zPBmjhPybi0soSIL0xbyOG1jHQUsHbsJtCanC2Oq5vZuykV5VBcJAs5HwDh0yak=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wjlNY3UJvc25DnwzZi4uVi5qud1R2pq454yO6aXKzgl7E7AK0
	IgK0gOZ/vDLrhTvm8e2rnDUHMc6kBZlhX5OW3DyqMU62rdD8ID1yp9kveHuOY5qzkG8jYnN4EC9
	wb7BL2oBI8mLZDGy8VV/WVxZwnI9lORGunQNlCubb69nTIkbPW6/s6bgXZi6xbOk=
X-Gm-Gg: AZFdTZfGnl6Ehf4GHOXA/3NZJm0Z67uGyqodjCHq4dub0emgymse9H45NnCUwEsPHFk
	mbU5MHAyc1SoPfSDEOMBCOFXhBnWSzEyNSkGLAeQMouyOWdlVrd4jMJjiOLspu5Gw9TOCoKpTtE
	ahdkrQcN29TL8TJb2Avvo37FihjRG/xGD0OvtBoSDLnJ2u1aWOtSxjlwyPPBY7Wy+E/ycQtuHpl
	qh/zxFe2haXwMB824TGzs4GNvSc2G/w+GfSZJzcHvlmCyz+OUfrerREABAKKDEY4QdLDrpft7+5
	w40Dkx7TplVGv76mXxESxuxixrFS2DsRj4V8A2bPDOpP+gBle3Tf03pJAfoFAEaGK+mjTFPeCyl
	/4nt0KghF3rxqko2vr8oFZPksr6Fgda39zYkF4LiHLp5F6wFPXKhGhkovGQbZCzxC7A7Vu6g=
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr950706985a.5.1796905257261;
        Thu, 10 Dec 2026 04:20:57 -0800 (PST)
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr950701285a.5.1796905256681;
        Thu, 10 Dec 2026 04:20:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66676123sm1695640a12.35.2026.12.10.04.20.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:20:55 -0800 (PST)
Message-ID: <411644b6-e085-4daa-8b2b-e8c8bf40bcaf@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:20:53 +0100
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
Subject: Re: [PATCH v4 10/14] thunderbolt: Make nhi->ops optional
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
 <20261205083342.4009278-11-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-11-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jwmLltDyvM_O_yBGOQSRHRnOjE4kYjMe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX85MF40Lgq7Hl
 n1GTtlfhq1yvDdpKZRdbU4qAbfrHS1zu177RGM5SSYcamh7wx7oHgU4fTcCA5/GQ/WTSBDf6KoF
 S9GpiREvNBYRrlk8jLDG2I51sHKrdao=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX+dtIZaRSgIgM
 EntN/ZiivZfE0QhPieOG9xWHoIzx6mEUv0eBBSlWLcplSAAJSjtjo5ot0TIArjzKg8ukWlygYNF
 SYaA6MaYKIPp/7vk508KrUqiX8BxPy1c8AbZhz8CRYnPwvf3PR4ZwOzvjxf+R0fEpjx+Lw7dp10
 wRKdRzHXen1Zk8HyLcyxav//odtbe2hAEgYRuO5Z0De9NgTpXAF6ptajSbNkuhSu3cwsD0R/CQ7
 ci3EXuQeKR2ga3VysXmawqIS9R80A9C22AE3gR+mfo8sCLcfGIDx4ciQ10+UwQGHKdEmqmusXSa
 tDX96ZUX8PHM0W7iV6XRBgFYbEv4v6qYdDtGd7j/BGehASf2QuIF71xZtNJq3Jf453TTkXyCepf
 O16X81wBSR0FvHE7icZQAwyxFOOC76ygl1d9SbpK0t42dzIxaiMg7+3+O28COabcdvXC++Rey2H
 I+4wBLFiM5H9DV4GtCA==
X-Proofpoint-ORIG-GUID: jwmLltDyvM_O_yBGOQSRHRnOjE4kYjMe
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a992a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=I__mV1GmW9er5O8e6C8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Commit dd60fb487e55 ("thunderbolt: Require nhi->ops be valid")
> previously added a mandatory sanity-check in tb_nhi_probe() because
> ops->init_interrupts() was required for all drivers.
> 
> Now that non-MSI-X interrupt handling has been internalized into
> the NHI core, simple platform NHI drivers that use native software
> Connection Manager may not need to supply any custom callbacks,
> leaving nhi->ops as NULL. So make struct tb_nhi_ops optional again.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
