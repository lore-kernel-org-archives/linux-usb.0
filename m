Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139315;
	b=s+9eJ2/Cfk/0dfMH/zu1wNg8IXSbnsOocZPfq/G4W1RHE+GDUPZogbNPtyGdOwuYRwnn
	 OdKpvi/fI1hFcWBh2q0VVra7q02tD1DYF4/olB0IPZIWloqSU3WhG+bKH+6rb+O2SV7o7
	 zxm15eyOmuX2+SMSEnJuF0laLe9nvh1p3JkQZ5iaLDn7TtYQQZm5ao7T0QUYwVhPWKQHd
	 Zqo49ZFpvhL0eoFyZ3IvX20gnVDerChcUD7iMWrUjdcB1W2IlBPZv6bJ3vjmz3VvKMBZy
	 2uRKq0BCgIoqF7ERsDkopYLGO7Xh3PgBqS6cxWkn6nILfoZdjKZ6wvucfJfrUR8XAAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AzCX8RH1H4U7bMOWQO9HIQuWekyAM01tdNvWDmtE4yw=;
	b=zfck5/ulzpEgZZVuadqpbs6ewBNQubnRCiJPZ0HuFIPGk6nLjrJG6tgT4TFhouGnlfQF
	 KeWwAYMafXSPL0SX0nEfYUZzaLXcFEyHNQ2YtftBdCJ7It3evbbEaUQrG/wzS3UJ3Uzbn
	 5eH1l87NZVvI9LqidjRdsr04HQzImT/A1DO4L7Z4ZpNkGhCiCW+BXDTObJuPeJwLHy9Lg
	 zC5lsp//9HBU2gBhJnyaT1LxhbqXquWWnLQXRf2TPeQB2VePdtk2BkeSZBc1WdZpqasyS
	 DnS74mXLe0m4ceTKA/xaVLmMYEV7NG32UaNyBYucgOYPoYkQJi5O+H+2gYLMZwANoxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XqI437j/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jrU3vq7m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C47606A322
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 15:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C47606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XqI437j/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jrU3vq7m
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ikC1996642
	for <linux-usb@vger.kernel.org>; Tue, 1 Dec 2026 15:35:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AzCX8RH1H4U7bMOWQO9HIQuWekyAM01tdNvWDmtE4yw=; b=XqI437j/wGzsbV4b
	xuaH1B6jt9Ct0D9oh8X0EHXrBNdXMKixABOUUWhtKwSL3GS9C9IHM66N3MicCkSE
	uQCK62RLnYSBGrHuoi2A9f4Is/XtbIdVHX314531Kfi+na2U+F4wCDATqdLFXNCy
	dE5dwJ3ZYbVULZjt58CzO81A2E1r63f7FSniZv39REaa/B9qn/POxBxXhsw3GPp6
	iEzq4RXZuO2Jns9926POHEpF/+XTa5wTE9vKtQpKiHgvWLCTruq1g6VKtd+vnteJ
	otVACBA5SEeX/h9l+YMH6TvKBIuHVUewtJGOOeMvxaNOunzqJOPs94I4Qop7r7ye
	vkCLtQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm0gd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 15:35:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94965dfec53so112135985a.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 07:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139313; x=1796744113; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AzCX8RH1H4U7bMOWQO9HIQuWekyAM01tdNvWDmtE4yw=;
        b=jrU3vq7mZMzQWrL0elz9TUwMVTH8z7tNwq0VTd44BcbdUsbneOQ83svK482HGHISM1
         q9qtishoeQJWfItTYTGiAHO+nbJOxZvyV9Wn+hDFJ6eDE2jNKEwSC3yoD4jr6Q7a0cQK
         53vCE7svhMBYldtDzWAcm2zoNFY55SkToz43Rk3oTR72uo+snP0rDNX/5C1n7HU78Wgn
         kveXJKtwEbyvVM8WOccbQT3wL0zowkVvymJE2lc5GiR2/hVT0cbRPKuAxpNwhFkiKcZC
         Cuy1uPzSh5ayFYUqt6vKWKwgPNeA5Gb2Wznfmr9TUkjATM47ZMQAV1mOtA+GoBDEKtMp
         JZGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139313; x=1796744113;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzCX8RH1H4U7bMOWQO9HIQuWekyAM01tdNvWDmtE4yw=;
        b=GakvvBeXa1O+cPj6CxcGCE1BBn3ZTncDei4nxbkeu4Tnd3fYFOR+a6z2yAvy6VcXe1
         vXHIRllHGjFcaRjiF/gC9jZijHjk19sDoZksjBEhuidAwUns4RW/mRCA4A4ArvcDDrDB
         H/EmefNA12cJVc0QEsHiSQGJLDm/QkR8V7RfXlPknNjZ/Z8gZ1RDbLI6VC/GQEec6LsS
         yznegXXUlWP5RXGC6JN5pJK9t/191nzXYZNNsxvWbfFA3hrDV91+fj06d4/dsdj2Qu00
         8nY1X/wMHh1YNPupIo1qZ94UseswmjGQkG/FSu88TyrD5sBAuzFe8w5o6Q0EOhPFB+qw
         mY1A==
X-Forwarded-Encrypted: i=1; AL+hErELb/2iLcT5IevCZBQ4irO7rka7q4kwDfR5lSsg3z89AYttGgMS7yRCIgUbRrUi//4meGGITTE1xwc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Tm76WBSYuzXwdayDZlnEPSB7bbqNwOs5RQVhB6tGFN1JWXvu4
	umdiW92U9CeH3qtBHVUjGtT3xGo8KSzKOTRDlfTPlZ3GiMpqCYwNo56uHbqCKx6+D2VFGnQETQB
	vO4XzE0hXhVOUjmKZ9RFEkIyl2qo/IW42C0wAG7zEqEdMv6u8tjH4Y9416+8l5sQPK390KMM=
X-Gm-Gg: AZFdTZcE1kbeb1rwm5c/1nhltnRfu2UiXSkoO7cpaJ0yjQhwqK0YrKG2bfhiveNJhLr
	ede96EBOey3AU1wV9VC38gGoFLNOOiNYYQ2mqcjWvdRYp9pLja6dkyJnQmGfkaV5t5ovsQCciAE
	VeTW9ecqHqbCwab68g26tmTeY9QHSWJy/5ZJtZcOVEw2lpencq61TEwkbp0S6p80eCcogQF1nVj
	KT1xLOZiHi7jn33L0kE50A2dw7YmAnA6VxvEeRRFKNL7cV7IOn7jE4zBdSnM5Oa7LieXTCobr3+
	8ulD3xSjDO5qhwFpn7+ftH/onsuqfZbeb+hFni6TXfjIWIyZWxca4YXy4p5bpCRB5jTb2qvDeHH
	aYlwMF/fEr6IyT9cDkWI5WgG3D4alKC0wCxpz8hgKBfwI8v9FQpEnuesyQu3u3/J7kGd2+A==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6798316785a.4.1796139312677;
        Tue, 01 Dec 2026 07:35:12 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6798310785a.4.1796139311936;
        Tue, 01 Dec 2026 07:35:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b03723bsm1255190266b.87.2026.12.01.07.35.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:35:11 -0800 (PST)
Message-ID: <39a8f015-48b0-4841-aea0-94945b8934da@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:35:09 +0100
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
Subject: Re: [RFC DNM PATCH 00/15] Qualcomm USB4 host router
To: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Cc: Birk Skyum <birk.skyum@pm.me>, Mika Westerberg <westeri@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261201062155.1264654-1-felipe.infante.de.castro@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201062155.1264654-1-felipe.infante.de.castro@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ee931 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=RU27Sf32yozNDqohChkA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6DfICGIRRTxO
 5VQFWe96bUUBR9lGp+Eh04LckoAoMfN/HJ//KMDOFGzevtIzxmhrqsvosZ+1gRxJ/NCv4Uhi4y2
 /Db3wLDgUOuoTXhZosALjUoHTyWZTDA=
X-Proofpoint-GUID: DO6bm0Cb3LZ0fpcbY8UMcfRzDYbZmrRo
X-Proofpoint-ORIG-GUID: DO6bm0Cb3LZ0fpcbY8UMcfRzDYbZmrRo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7UceYAeSnrPj
 2YIE0GqR99/YIn+F2uKF+2E+rsR/yEpvt+ciKi6UFDQNZNlQ3+7Cn9a6srLDy1JFQKdZyAewstA
 jvq0wzD4nOXwTrb56S8GoWfJOAXYYB7d3cThOFZXActqg9evfUyKw9ZpN93nEsDyBv6hJsJzpse
 POpqi9K+UCN4yq+UDHmYVdnQ5F04XuTfVN3BkQcz3TDmwMuihuLQD251P6jxWzCXiWd+v8BK0ij
 mRWleNu42uwOV1HNKUcgiP6hbkPCB4i4GK7j1IidG8LftCRAOh0HNi4k0A8PaK21nE81itQ2M//
 A+Wv2z2hhCHfYowrNbxRC+XOQ8d4xzW/hWL1cwEXssN9xaZ+zpCbvjqJmy7aP2ANeAoMpwqR68b
 4TKqh1GG/oDw2uF01ZlEL7jo8/9ELNsnwRhIQHSozEsmNylStlNLGNabgByrFjZa9UTjhqYAEu7
 SP268hwTQK8QDlMegKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On 12/1/26 7:21 AM, Felipe Infante de Castro wrote:
> On Tue, Nov 24, 2026 at 09:01:29PM +0100, Konrad Dybcio wrote:
>> Said state machine is an attempt to tame the delicate clock setup,
>> which if we don't get perfectly right results in the machine hard-
>> crashing. More on that in the big comment at the top of the driver.
> 
> Hi Konrad,
> 
> One data point on that from Hamoa, in case it is useful when the driver
> gets there.
> 
> On a Surface Laptop 7 15" (x1e80100-microsoft-romulus15) the SoC resets
> about 50 ms after the host router's USB3 adapter is enabled (2 of 2
> runs, either port) unless the router's USB pipe clock has a vote:
> GCC_USB4_0_PHY_USB_PIPE_CLK (0x9f0a4) and GCC_USB4_1_PHY_USB_PIPE_CLK
> (0x2b0a4). With dwc3-qcom bound and awake their CLK_OFF bit is already
> clear while the enable bit is still 0, so the status alone looks fine.
> Voting for the clock before the USB3 path is enabled removes the reset
> on both ports.

Some clocks have hardware controls + the status reporting on pipe-
derived clocks is sometimes hit and miss

> This is on an out-of-tree stack (Jim Martin's Glymur driver extended to
> X1E80100), not on your series, so take it as a hardware observation
> only. USB3 and PCIe tunnels both run on that stack on this laptop.
>
> [..]
>> It requires
>> loadable firmware which will be posted to linux-firmware soon.
> 
> Will that include the Hamoa router firmware, or Glymur only for now?

Both are now merged in linux-firmware.

> I can test on this laptop (two USB4 ports, PS8830 retimers) whenever a
> version of the series covers Hamoa, and report back.

I have the exact same laptop at hand, but I'll gladly accept your
testing when that's ready!

Konrad
