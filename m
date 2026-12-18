Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598655;
	b=Bbs6T3Vih+pzYhbdO/YNEFiKbigqLuAzHtFD9PCdvl7EYF1Yubdpn+rXVYAy7QBP+vGt
	 mRXedHQ7to91QsVoQJjPmwYOiPtXZpmXbUMAwKMZ6fEbwa/XG2KLKYw+hHExkLvlANxYL
	 +nXs+L0Bbbg5Mytqy+yJ05f3sLsZZ22MHmQ2jHqi2uVZjf6AuIpmPntBcNlRjfjd6yQTH
	 DLN6FrAjIHuQRwnHUo1/YhkKMklP3Mw6BtfESuT5WEgC2L0chNHXmtYvDt0InTcO0q+hE
	 v0rGdLZ9c/bbBB8tKMPHpDMIhW2QDmVtNTdIr+tq9ouZof4N0BgnSRKG/MmYX3IgZQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598655;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bOJcpXyGUArE8tS/7XrhuVVSjQ/WZLb+aHac3ga1e7g=;
	b=zqg/8xPoiCfxEOsIlvMx9wvQ2BEQUc5ZpGnYgTUQaMk2TwHe8W5mkICuNDq0jpvmoaF2
	 5EdfaFVBPUHfJlw5mdYmzWLpWJ3C0rhghJbyld6ncMhD4IBdQzqtxB4fe+hdsRvvoiJl5
	 bLqFtBXEK66meB/PkTNJlppZyvjwJdfFWce+bi95tLTCE0nWtABAkc/rwf3gPfYAFPUcC
	 nmymPNDRiGaoWSOeB5qpgf8lvuIMaN+AH4vzqnNupq3WrWex4lugIBjc016ji5RC/IHsv
	 3I0xEF3hv/YmwYAjgypeDxQJmvYRah3K0UrDGchkz6+Wgh5T3+YjydBeYgAGXBHjwUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIXICt7X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ebyza//g";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E272F606A332
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E272F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIXICt7X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ebyza//g
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkt73727355
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:57:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bOJcpXyGUArE8tS/7XrhuVVSjQ/WZLb+aHac3ga1e7g=; b=mIXICt7XQ6FuJEco
	RbWCE3hVArovxD4RQ4C7ThEzsUw3BlRXqub1jlVRnNu0wR9zkyRFmhUDPTMN5nRk
	kZoBUybNiYC4u+aXzKlGWfwr6+iOMxNhvN/n3x92vbI3LQhDWMPl2gv3/vGfa1Ad
	2SyxPeOVLyGP3zPFcwsHSlBIKbVEoyQe4SkxjDLgIGSI3cd6WCdsTLlkigwYeeBb
	Al4rcnnxd03t20Fe38/jKqGdYnyP7Af+MX452saQu+lRzrF6pjKadBme794lpojf
	ScUMBUe5xvfKz9moUfrAOLMV+dNCXpFIDdVUIehfO1+M1ndO1YLV3LLmzfhbw0Rc
	h3au0A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9j6y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:57:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so3885781cf.2
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 04:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598653; x=1798203453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bOJcpXyGUArE8tS/7XrhuVVSjQ/WZLb+aHac3ga1e7g=;
        b=ebyza//gWZniwSKlStiVb6plbPHXVsJ4GxQQOmUzpS9vetXz8PXrwEzMomFIt1Cqbi
         izkryguA3HpJbX50Og8/ApnlF0fktjHGm6YHn1jd6AQRslmPiDIQY8oh4R4LmDJrk6RZ
         v4jvSGg2YKs0HMbuHnYhTgnKoNrsPY+Cb1xOG39yAcFw+/Cxspjy2oZBSuI8PjKYgJ+o
         ZrrcecebVBvW9YTU/Ke3YcPPPweB0A6Y+wfcV+MYSEN2gScwPTpyGMADlCRKsjOmflq/
         93PR79VzLQ/xKyJhrdUHCkCzyxwZL78KWkN9FM4TgZy28ivprfdiu4uAPQqtvplek96j
         q8kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598653; x=1798203453;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bOJcpXyGUArE8tS/7XrhuVVSjQ/WZLb+aHac3ga1e7g=;
        b=q1IgVbJe6SBwTWxH/VMXVZwrwG6wrIEiDRpoVjmhdZweIJbMIguFgAh3BwZsnFTOjx
         jhf6FD6YjEWhsU8REmIa14U8qJR/2H6CD+UzIQPXPczYUGqYc0kXC2KvxJk+auebIrCI
         vEHeii4w+2mEVeOoNmG4mLGfmfIRNgXwY+jMTn1jBAS5iSPXfCJ0lqE1IeMIO+o5ZxnY
         rsTKWa3mqBYKYn7PIimw55lsisdrxPeM9Pw2AWR+79uqEcM9tCT4xDsvAPWPmX/hnV1F
         W3PN1UYaecV5zD7N/VUDn24TRd1w51DJI9ThYs0LEM3oHGLx1t1dTjQn7XKhvVKJY0bn
         w6yg==
X-Forwarded-Encrypted: i=1; AL+hErEfJ1NbEfqDv+/oCwPO6kP9YxsHnpdNSILy3hXmDzNuEsyCVIpPpx2SOnPC8sRj9slNPVm1O6EjGMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6J6aWddZHvms6EwM8UiN6VETSENIU8FjnQjiQ2s86Ou8m9XHX
	xY75/mXi0f5yN++SOwWEt9PMXW5iWccChSaULt5XLn+JSj/mjWq/p5vSIjyLlc9GvNJfoKYeI6m
	amPFGPST4gpvcEzAoro9jQP8j0nBAwWy8iNm5Uj4kPnT99Xx6dq4Vmz+t8HYgc/0=
X-Gm-Gg: AZFdTZeme5Z+2+QTDvGLDnbKKgs+EfFNNHsICOH4Z6uo68jb45vilu1QMrJ3byA2bEf
	wyX/9ZerIe93XBOfWdCyVmyruWAycYI+ZcbrgXkT53qekw6fGqT+ybjMLjrRO98Qh9NZZqg1FJN
	T7ebVG9y67/oiZm1X9xubVmt5awdtsfZyN0Vg0xfBx5IhEfynjk7BXJFxVs94Y9RebgIdlxHH27
	9qIE173rV32dMPTjlyBRKM8uA+1cvC2wNRvX4g4/tRusucYGn77DvAWWxwP9QKxjr5TtEI/fzCE
	79/oKh3DqQXXApo30if3BWDC3KMGQUwh8/LJgGfs9HoOloqpHf2/vsTLwjjew8t4P/MynEdk6Op
	0I/AzgnoKcnl37D58KhiydTsr86fOEuTASy22MLrxwz8baFaGaoIaloOKhv/VrsJRUTt9FD+39y
	7/VXUA+w==
X-Received: by 2002:a05:622a:8412:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-56050a20ac2mr94445601cf.5.1797598652918;
        Fri, 18 Dec 2026 04:57:32 -0800 (PST)
X-Received: by 2002:a05:622a:8412:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-56050a20ac2mr94445191cf.5.1797598652337;
        Fri, 18 Dec 2026 04:57:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm259660166b.67.2026.12.18.04.57.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:57:31 -0800 (PST)
Message-ID: <8bc835f6-92fc-40b4-beb6-26ee064125ba@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:57:29 +0100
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
Subject: Re: [RFC] phy: qcom: qmp-combo: Gaokun3 USB0 xHCI stops responding
 after USB3_ONLY transition
To: YoungJoon Lee <getfeus@gmail.com>, Pengyu Luo <mitltlatltl@gmail.com>,
        linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
References: <CA+m4KrAQZeEUL68dwJnVpO_ftJSS1ed86_XgnbW1g=EN=xKRcA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CA+m4KrAQZeEUL68dwJnVpO_ftJSS1ed86_XgnbW1g=EN=xKRcA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX1EDt5eBBMvE8
 /i3QeV5BD+Q08jinBBw0mw336TB4TeKjQyeWauSNqSj/iVSUoo/f6VFU3hoihOGsQkiqjfeOzdm
 4vnrDVWfgyhpnaKmQiKn8FqHXgbRj2R1Fx4yeyUio0rovwZOT9X0Wn7BIQuDAiNlBRnY2QQBinV
 pAvbfO+2RzUIfxggXtd8a/ZeGcVnh0p/OG/E8ZUoAcXHc8+QuqKZmpqoBEaDNdqYw5p7R9gM27J
 u7nN2qusJcUEK7BcZcE2rSXgi2iknfmy88/q6AxTaoAZhlzJJddDnYKP8wfcNE3dJv7S7vqj7v5
 v82yuea8X0uPETyXyh2kCGCy/Oc93hgEo0VQghMtST4ys2RdZkTvJ35UtzhdpRmWBa4Hd/NMe1H
 LvY6G2QP5Eqa0Ts1A9INS5XUXbpB817dXBIDxPfAyvEiiDdTEcB48Snxj3qaXh8mIiPIpOiLS+N
 XKWCCHM/sBH+LYTbEBQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b252dbe cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=UcntCZzB9bRFh-5gN6IA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 9_H_Yeo65qVzFwB1tSZ6na9qgCw31wmQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX6XMKAWJVnH6/
 u8zNTRvseD2iu2+YKNSm55zKfW00XgVgAVrhAGklJ2IoquFUoSahCXXaRlILSwUDS2cR8vhuMo8
 6746c4bsjxLESVhBn4CY50RYave8RPo=
X-Proofpoint-GUID: 9_H_Yeo65qVzFwB1tSZ6na9qgCw31wmQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180051

On 11/20/26 10:39 AM, YoungJoon Lee wrote:
> Hi,
> 
> On a Huawei MateBook E Go (Gaokun3, SC8280XP), I reproduced a USB0
> xHCI controller hang after USB 2.0 storage had registered and the
> QMP PHY switched from USB3DP to USB3_ONLY. Changing only the HS PHY
> PLL supply reference changed the outcome in a time-matched test.
> 
> Both runs used the same local 7.3.4-gaokun3-touchtest1-pllmux1 image,
> initramfs and command line. The stack is based on Linux 7.3.4 and
> the Gaokun project's 7463df37160b device sources. The port was
> a600000.usb, with QMP 88eb000.phy and HS PHY 88e5000.phy. Both DTBs
> used L9D for QMP vdda-phy and L4D for QMP vdda-pll, and declared
> mode-switch on the test QMP. The sole B/C change was vdda-pll-supply
> on the HS PHY, from L6D to L9D.
> 
> I booted with AC connected and the test device unplugged. I attached
> the same Patriot storage device (13fe:5200), Type-C adapter and USB
> 2.0 extension in the same orientation, without a DP display. First
> 480 Mbps enumeration was at 600.413 s in B and 602.532 s in C.
> Both runs logged the same QMP mode transition.
> 
> B (HS PLL on L6D):
>   601.750124  SCSI disk registered
>   602.372963  QMP switched from USB3DP to USB3_ONLY
>   640.995390  xHCI host not responding to stop endpoint command
>   640.996749  HC died; cleaning up
> 
> The controller reported HC died 39.247 s after disk registration.
> The USB device was still absent at the 114.85 s check.
> 
> C (HS PLL on L9D): no Stop Endpoint timeout or HC died in this run.
> The first connection dropped 88.300 s after disk registration with
> the cable still in place. The port started re-enumerating 0.336 s
> later. After the disk returned, it stayed attached at 480 Mbps for
> 90.092 s and completed a 32 KiB direct read. An earlier L6D run with

L9D is correct. It seems like you had your clanker obscure a simple
question of "what's the right supply" in hundreds of words that a
human had to chew through.. please limit the verbosity and get to
the point next time around. Submit the fix as a patch, please.

Konrad
