Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808962;
	b=w3dcTEwfzwTgKaH1DsgyIC3q7shSQv6SwGVLwb9tNHsaDQt+Mle9Bjui2cGU1uo+5pYJ
	 Fyh9pUvgWClUuLbsdO8rLkDKu/Obq6FyqpPWXJfIYJB3pe/S62NgdvL2aK3XpE+R6YWvj
	 BrF1xuAAySReihoOEAdeE0kdluvjMX6u5HRyWyezk/uLcG/Pody1ACGMAC/jM1mWpD3EO
	 HyxeaOaZy9yPZ0+Fk8/yNwGrTa6xZ5cxFbv3ivdvaJVuqouR89NRpNWSy9CIlRcEsntub
	 fSAmXv49Y4O94OCc1/iWSCJ5xt7VBFKzcq4rr5D927O0wmRAtkvyisu1ZNt4jeb/4qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=;
	b=tJBniwcXACLs54CvMPIhNP7iWQHX7hsNLH1kusO7yqHM1thmriawOwFkGNiQjcKVpBc8
	 tW2w7vFiKwGw9b0P+iMQf9U7vQIqMrLFDK6eQeyNVQpFRLzC+aQbgkQ+GODhFlJKYvdY2
	 EQjdoPsGB8tsntrUml/BGF1Xj1zyumrXgfEA7ICHZqwoaV6sqv9LPCV4xkqgvaJCFEU7/
	 vW/33W3e4D8j91LsMdCAEZJFY77wLvHxzfY9k8nEgtI4oxIJxSwqJpR8nDc4QZ9FgeFwz
	 ozil4GetaWZ3UMuPS5aSpTWofsl7mfKbAAeoCNe0GqfrEmktL9wLglQGzf/9gz/O1Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QVUXS6ZB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kMasJfs5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72EE606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 09:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QVUXS6ZB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kMasJfs5
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aFnZ1011764
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 09:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=; b=QVUXS6ZBue8Sx145
	kunemYUdnNkuyHnNLgdBRe4Cos7NdoWq6gWCQUnJWfr86LOEmzB44DVU8eXTNu+h
	1a6gANM6U8wG8m2OFfEoob0C2GXWwiV9RpmJi1l3u0RAJeAHerg/AeWxuxQgnxoP
	yacuX11vejGl7JZQyTlz659S2df6GDcNkxWfn6TTLhE7Q5um7WFbPB1Vj1KD9tvK
	F8bYGgNI9Ylx3iOfi1AvTM505auszkrKXJ/h1cfK1S0TIjZphf0WgFpAIFbKf/hj
	sSbRhuz891CPDpyVsGdViI2An7Z/M0VlLoCkRrdhP+Hm9dpuBkdbVNfRZ0UALiCU
	nT7wBg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresapy9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 09:36:01 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso16623885a.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 01:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808960; x=1797413760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=;
        b=kMasJfs5uwilOUHKi0r4mj2rZ8kYY3c/EGBNsCucQC15H4MkM+O6DuLYvVpa7cV2l8
         KhFp8im64zxwUrRA5dtZdMXHvqtOQ0/fg82uELD/stciHWtcHbw1Rd04Q41LKnlkuCLe
         vnXEqEm/bUyScHtkrOdQX1KwXrOCMYp1skddUKx4+wIG1V7bG4ry4GDPhBLaTMpWJzo4
         CjJAhifSImLRGRq+ppnsLWUHJjUY+uFSYcjIDbeQKqh2QgwPmjmzsn3R5hv4v7oup7Nl
         WjK9PTFhL+tA9A5jx8XsGngQ3idi6RKgfWXL3qAbhmqXf8dbRPjfHtD5y0Izzi9LB91J
         7VaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808960; x=1797413760;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=;
        b=tBYOOILloG9TYRgACUKtJv5NNodZedGv84K9q9LbrTz8PFXBoLTY89OvDsHsehunGF
         zq4oai4AbbOZTOrv61/2W8ix+IbFQDhZSjUUvGgpsRRT+OqQpmwDFvkR79LR9S/Qo157
         Ejgpe0KpWG5S/8NfF3slT3F6jG4TgEaZATbbdQYvxVghDQm8NKP4Cf/8Ccux17A9D4Hs
         KLIFP2NHx2+ZLXfexlr2ocFhoxn/V82MbV49sF7DgebL0PGVG132pah73uAOdfG4wW7w
         nqniYIjF9W6qjpq7p5QT6pPy8D/22t6YzTxs7YCzgcm6ckhZvW0+P/9xedLNKLHYjVBg
         w2OQ==
X-Forwarded-Encrypted: i=1; AL+hErEne3nWCYEmcOsOJGlLZpn3YL18izloleTwwA/TOjztGHZiCxp61HTBtwlRjgu3rE6PdzZ8Mgjoc5E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oSg521BxJsPpibMk8ctMes5ZPbhY8YIdGhh4r2HXt6s7h5e4E
	AFZNkiv0bCuJYWXJgucyzDPKmure44cYSG5cG/uFPQvEtxnxZ51dfw6L9P2DrTdpXwACh6ARrYc
	DKZyQNOFj6LvUJWJRuXfcurJtb1rAya8GPMO0Eo3E2sgUzC/o0rEUJwNTi/OKe6k=
X-Gm-Gg: AZFdTZehDfNyR9klICifpbwpPGdn5S0zCyw+DzRttcm5GheiqbxRKUqRmAxi7VPh5lY
	Ln/2DjWBcuzqwScglh3rYzWJ1FZ0Ib1fs0gSiVEP3Df2WuuAuujpzK+XrQSzTj8w1OQyh/zcDhI
	1vXw+ucFh9i9q7bkXJdZQDNqttc3jVpivTmstetLQD8NJI0eFEkKrUOxBbKduEr4/r9x14iZq5k
	iij/ezTudPqO3pAOZ0pi0BHzewhJqtAfSzUqs5lMcUVHWDGxdbPOC5iGB8bSvOyGf3RRSz3TIlm
	GVg5/c9AFNJNmsdk8sB3wYXXYzYJefkFxUo75p98JmafMToeOXY189j7EP7qFjJTNDxblx1XD7q
	j2UKdszQjSxmsQQVETixTCAEhzlrHNlobEJHfsHbYNkoUoFlOHsqo9v+hKtfE/phNvMc8Pg==
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr97229485a.2.1796808959780;
        Wed, 09 Dec 2026 01:35:59 -0800 (PST)
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr97225785a.2.1796808959313;
        Wed, 09 Dec 2026 01:35:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665c58fsm518956a12.22.2026.12.09.01.35.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:35:57 -0800 (PST)
Message-ID: <a16ecc1d-5b95-4f29-b173-ada503c22b60@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:35:54 +0100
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
Subject: Re: [PATCH v4 12/14] thunderbolt: Increase the lane adapter link-up
 timeout value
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
 <20261205083342.4009278-13-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-13-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX+ilvi+q53sl1
 nKgV+voptRW4S0KQl8gaaXXunCxa2Jzz0KMuO4ku2VKr1Uf4D0d3OFkDAgkaRIskOH2nSOxS8rQ
 pZJ/sXLt1/o9AXMlqUiCpusdZ6ZEL24=
X-Proofpoint-ORIG-GUID: XkjQn_yQZSKQ-F_4w8zWEPm9eHCX0fyf
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b192101 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=s7ejEvQg8AGIjrOnqhAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX3n2fDRRMdHu/
 HHWBfUGuuH6qplPtwRuCFrqtOFNahbS/ZD3RI23qTevANmA24zNj7u5xRg5vtKU45pz4tBPCRy5
 iChuczVBdhK3lpp20xt31wwa20E3FA9K4lVC51asgFsGlpC9bl/i48TPF2H4ZU6nN12rzx1kWgA
 XeuntK4yUy99hoSpybaaeNO2gAMTawiyMdMFCafBuAbELNV7Z251/zo83y7Oe3JqzEgTJoYrJkf
 8kOzqJ799Hn4yCEXUraUnyEqg1B22fBY+WaF2cuRtQWFQx+xezWtrLxiMU3zWiVx2SJ556jcLWH
 761muc4Jn1IkMGSPMqZDSOTY2zFrPXxO9dI5Rm2CpGYxfwLRkmyDmjwy2OpDHGQVAETPmdSqomb
 ROiijByNz1tsNgPKadFwTDzluipk69v0XprREn3EBlVjXXGvrwQNonfPD74EtfblaG/0bKozBL9
 wjusW2zFVulEPlc+qvg==
X-Proofpoint-GUID: XkjQn_yQZSKQ-F_4w8zWEPm9eHCX0fyf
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
> when plug into a USB3 device into USB4 hub's downstream facing port
> to trigger USB4 driver wakeup, encounter the lane link up timeout
> issue, then cause USB3 hub disconnect:
> 
> thunderbolt NVDA8100:00: 0:1: failed to reach state TB_PORT_UP. Ignoring port...
> thunderbolt NVDA8100:00: 0:1: lost during suspend, disconnecting
> thunderbolt NVDA8100:00: 0:4 <-> 1:16 (USB3): deactivating
> thunderbolt NVDA8100:00: deactivating USB3 Down path from 0:4 to 1:16
> thunderbolt NVDA8100:00: deactivating USB3 Up path from 1:16 to 0:4
> thunderbolt NVDA8100:00: 0: TMU: mode change off -> bi-directional, HiFi requested
> thunderbolt NVDA8100:00: 0: TMU: mode set to: bi-directional, HiFi
> thunderbolt NVDA8100:00: 0:5: DP IN resource available after hotplug
> thunderbolt NVDA8100:00: looking for DP IN <-> DP OUT pairs:
> ...
> thunderbolt 0-0:1.1: retimer disconnected
> thunderbolt 0-1:1.1: retimer disconnected
> thunderbolt 0-1: device disconnected
> usb 2-1: USB disconnect, device number 5
> 
> Completes link training at ~1.48s (with two retimer) and transitions
> to TB_PORT_UP after change the timeout to 2s;
> 
> In the USB4 spec, Phase 5 (Link Equalization) alone is allowed up to
> 1000 ms. When add tPhase2~4 (200 ms), and retimer transaction delays
> (tCmdResponse = 50 ms), the physical link is allowed by spec to take
> 1200 ms to 1500 ms+ to complete initialization.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
