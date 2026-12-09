Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826382;
	b=orQJC2M+KLPTn/0FzbNycRL/DyaXLBqyXoxK3h5tM3gR+8dnLB4DSIG4E6kCQEj4Szr0
	 jdDQzvPursdUy3homTcH33yFi7BGKTe9be8z7B9DPcxBun7ydQDBpLu4pFhZW6luYkCqW
	 B3SD8IAutD0ZPjV3UJjaz4lg9eKEOEPw5ctnlujjW/ZeCsE2Q3qz9OZ6HPFbsi2xAmSk2
	 IHDrznjwDG82mL++j2OJ+qA/gTxb0hgdKGHCVIs3NuV9nzL+vSzOcCrDZWc54I1USYhRd
	 uN0U3ijP3aRbLvaxy2h699Z52dW53RboTlFRM2cWYH9Rixnlcg8B4Qtog5vWlZwttrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=;
	b=Qw7UM3BGKbx/WrSspJxqrToVq3CRADfatXI0I0eU7vqcztj0GzG/6EBqHuwBvuWtPaoR
	 +YOE8+gcHrNITyalQD5deivOS3h3scZZDwVy3l1n9Xjk17oVV+9pCPEX1NRmcLefSvItj
	 d1rmn6CZuyXhzOQ1/cyW1Hcd0u0i/LPMadMPG3kRDEMz4u27ZjzqKEoqfcq81NNCYc+uO
	 DkksZ+mCD9U5aRxr/HHJufxTTnCQC0TtXXe8EjDefScIQ8lXkftewzZZ20k4AouGLCyvb
	 e8Fdr/GcMBQU0PZlA9aELnaMyFPToLk3anHgQ7I/tMJLjqwItwKVW6NRb0ABz/nKlRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gf8v9YKz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZvHVgCR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3BB606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 14:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gf8v9YKz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZvHVgCR
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EISHv1918894
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 14:26:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=; b=gf8v9YKzgOkN1cYq
	Up6y5ApNPXKYNaYfAiBUb5GnbzCbdnoAVB2/+5b0Jc7m+KHAQLMlpXc4qcAVXAb4
	waz/Gnao0wF90J4Gy7w4b2k0FyNf4ImbUKORrL3Au4NK3IQ/XqIq/7vOO21pJTnq
	HlIcAjWaYJILdnQ+Q93u2/FOgGwR2Y0kEifwATeC+U0UU9CZqrE88gt0aw+42+28
	Jn3o9SNT7Deld4R4PS1ADTPYV1S15jOMdOSazWSqcuS1Ozaki8PJm3Za4h3LxYzC
	UPDYUjYnPrNf9nEokwlZFhCt6PAkzzYTwcFs5gx2URD3PHYMw2wEKCaQs070wsK5
	8pUhsQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mug13s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 14:26:20 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04580de55so6263355ad.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 06:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826380; x=1797431180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=;
        b=IZvHVgCRuzaZ8jJniBB5L8xO10sYLFMFLkDSTBcpNJIv2WF4IVviUVZzdG8Y3MxT87
         JjodZehv1Yniny56sZjgXxiaPDhn9+86s97EAwL1+k64U/fUuP7iHsCI2GFOKxkcD8rA
         AGYD0Z7TozuDwjiChATL+NPlFfKhegGPmtO+LsLjCuzOLPlk1jP/tPjDlUQXbakWNMPT
         U66Txuw5rhqMGAiP7gWMD9M6a6DeDjehdsePJMT1DroCaitjZzAhBdC2sQXbC2BAaM2G
         DWBDSsXQjNKDyVOs/04v3ISwbMGgK/FF4nOK2z8OcaPReDz5CxIt+IgjdndXxNsA2/x3
         t5hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826380; x=1797431180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGdpJT6TgyakeUe+oO1ydTJdjSxC7h1o8uqf0umN4es=;
        b=aBJrlL5jTmZRVvGK07CRKXfkrdLNuxxCuqoRqJz4R3jdyZqUSEdsJ7BM7K7GIE5whH
         mOlNcDvZIaO8HHjBlTxGdbznQsBGORb2OTz/Xcs0sNLwDoN8vBAQs1jM1Ar60imyVFjt
         Ue6OoLFN260WUovzPQ4dN7yURYdjtYMRcxIuPS0QGeWqMGEXOxLcf0AgbatbmyeMBDzN
         cE1DjfxnIXDPGJ/j5v7FwEwJEDlJMY6VyOchiCMBT5d2cOiaNDXp+YxTLQH7nqPuUqmI
         Zeu2sHc2nQhDKztQu0jhdI1R0u3e6BqW+AjTipO8cRqNhHMdbSqoZtlPFcOr+ALyvIR/
         v5qA==
X-Forwarded-Encrypted: i=1; AL+hErGyFB+x0UrZXGKXijgyD6IJTeA5xNC9RlNLkH7VgR61tvxg0FNi1KCrHztZsaDROLqrpceJfythKnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsZHV5/r8YxLSUD4NNCIeZV35SF7l5IcKy5o1dK4k756fjtXGW
	nVyPxYgjRMt0n3xKv3HHXVDpZwL7EKfXmtH4zOQCrUfs935QCfTQFts7v9LD6y0m1/Ebck1lu9e
	nJmWlBU14pgbMfKD6u2BIteeq9ivztls4VzpjDS6/fWQ/3YoQXlxHDXc1q/s/A/g=
X-Gm-Gg: AZFdTZeSZO8ktlv30xNqpNNpD+plbxvM0OmjEK6P156kuGeGfgSIBxTAGhglOgYhD31
	SAgPf0mtw6xyqmvcpBBFv0nYUczXCqcyOjAW9oTZ/V+RZunMmUFdl0k/dgXSL4pzjFDbMWHBUL+
	n3+y/ClUQYpNBV1GxDzWmuwpHpkqsUe0yZK4djfTCGIxWNbdh73GPGYZOiUQPB7dBjV4t/9R6qH
	IV32t1KkvMjPYsPHMGOZ7+hsbwMt843fPrAIN7ODyQHa6RGrKGbqfgUiKhjpt1EUze/TbGH2OZ+
	H8Q/pqm7jhX3UFV7StQLYxoySOaYhnqz2anKflyfNpDPaur1QQUiQ56bsphoMBKRQYX/wJK6TLP
	+vVi7GDXp3cZszBwiFXMCsgEOj0bWZaAgml5PWxhPL+IFM2TehUhwtEhkAFjTawmFgdP79ZCGdD
	/SUBhz
X-Received: by 2002:a17:903:4590:b0:2ed:3057:4f79 with SMTP id d9443c01a7336-2f42c55eb59mr28632125ad.20.1796826379802;
        Wed, 09 Dec 2026 06:26:19 -0800 (PST)
X-Received: by 2002:a17:903:4590:b0:2ed:3057:4f79 with SMTP id d9443c01a7336-2f42c55eb59mr28631655ad.20.1796826379164;
        Wed, 09 Dec 2026 06:26:19 -0800 (PST)
Received: from [10.217.218.134] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f9584sm17348105ad.62.2026.12.09.06.26.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:26:18 -0800 (PST)
Message-ID: <29afe56a-8887-4f17-92e1-9c86529141aa@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 19:56:14 +0530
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
Subject: Re: [PATCH v5 03/11] usb: dwc3: qcom: Keep wakeup IRQ enable/disable
 balanced on failed resume
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, krishna.kurapati@oss.qualcomm.com,
        peter.chen@oss.qualcomm.com, krzysztof.kozlowski@oss.qualcomm.com
References: <20261123104727.1539149-1-faisal.hassan@oss.qualcomm.com>
 <20261123104727.1539149-4-faisal.hassan@oss.qualcomm.com>
 <2026120322-refreeze-shortness-edf5@gregkh>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <2026120322-refreeze-shortness-edf5@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b19650c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1U5MBqgrOuqY4A2h5xsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: blkBWBBEfnZVxHymi5qGnDwjIVasnjrQ
X-Proofpoint-ORIG-GUID: blkBWBBEfnZVxHymi5qGnDwjIVasnjrQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXzOjL8R/qnyv7
 eN81Sz3aZB+Q35pwhvtqz0KKgWjwAuhAVEuxHKwx9yVRJWZXTCjKlIjQmCABB2m54KWIE3/JQsI
 7VDoBKB0OAJNs02qPtRdiwQZ07Qrnwg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX0J9Fjgu5imH3
 fCtCc90y5M18dpZDuY5fY6o8W2vIX9augdXUww3QiCgOHUgeIQCOkFCaAfsTiwhUpNZVBcqKfIX
 eCyHPSi/slKVxG6JV//wRx3O6L4jWcbbUjtCDfiROi2+uybXxpD5Q9sDgQPdDAU+D6ilYMdBoIV
 wJeOQIwwg6TTGd6ZNZAykn5zhWmtaCOaa1r0EIVHrPnDbzY8NHg9iabmjGR3paVrcCkimvXs/Ep
 LOAjc6Yvng0JPwERwYLkOtuczkgeo7xo9YFBzfw8hvSsGCDr/scyro9XsUrWtfGz9P9rkl0a70Q
 pk/zVJuYB91EC1cGj3++vtGrfTYk5LF7T3XAKIsirHe425z6Pocusc2Z2kt7W2s687Ff2MXlNA7
 B49uJAKjQZgZBkn6LYV8hWvPJFxLMsFy17U+RTC5+ne5Awekqk7zUB9G/xLWuY9xp/4D7Lf9Rde
 NGCZTuvFncgKJw/pJtQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090053

On 04-12-2026 02:46 am, Greg KH wrote:
> On Mon, Nov 23, 2026 at 04:17:18PM +0530, Faisal Hassan wrote:
>> dwc3_qcom_resume() disables the wakeup interrupts before enabling the
>> clocks. If clk_bulk_prepare_enable() fails, it returns with them
>> disabled. The next suspend returns early on is_suspended without
>> re-enabling them, and the next resume disables them again, so every
>> failed resume leaves the disable depth one level deeper and host-mode
>> wakeup is lost for good.
>>
>> Re-enabling them on the error path is not safe either: the
>> level-triggered ss_phy interrupt can stay asserted, and the handler
>> can't make progress while the controller is not resumed, so it would
>> fire continuously.
>>
>> Track whether the wakeup interrupts are armed and make enabling and
>> disabling them idempotent. A failed resume now leaves them disarmed and
>> balanced, and the next suspend arms them again.
>>
>> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
>> Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
>> Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>> ---
>>   drivers/usb/dwc3/dwc3-qcom.c | 16 ++++++++++++++++
>>   1 file changed, 16 insertions(+)
> 
> This series fails to apply here on my usb-testing branch.  Can you
> rebase and resend after collecting the reviewed-by comments as well?
> 
> thanks,
> 
> greg k-h

Hi Greg,

Thanks for letting me know. I have rebased the series on usb-testing and
resent it as v6, with the Reviewed-by tags collected:

  
https://lore.kernel.org/all/20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com/

Thanks,
Faisal
