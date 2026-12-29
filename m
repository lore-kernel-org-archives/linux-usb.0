Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798535235;
	b=m6ndywDz/JGXjAQzmIpYNRZ7NQWweTUM6s28Dtgmpgf3XMz0zQpOuQkkSPmksn3NQpBa
	 MeWsXHNB7VECvZ6nYUjjTV9vZPSsYVKeqk3O39O5Ia0dD7CO2CRnzwY1An45QNE7MCNkk
	 ZtsM+wlpStRpVL12OA7lght3ksIP2xWHG8bEnLVWF8QPSTYB2Kchh/jTaojGHikhAY+7k
	 CxYQV8KXqVKVAU1wyaDWIwwFHXfl6BKO6drp/U3VZMHNJbFtjIbspTs5z2bv0Rg6Pkqre
	 ebw5T7gTxnOj61HSWAY9TKsp1Jl/I5I8Zyg07n4af9v0gaV9CfXSt9tUoNyhxGRZSsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xjeN34YYJdZAtiSD28nhvCIqnVJJTk+f8jRG+DQpAHs=;
	b=Smp4KkjpXMs+TnoYrd/y6xGBikRtruUUARnQ2CfQpllQoqirELwMB6VCJYClyM4pJ1c2
	 l73kWBuclHHWi6MYHknMzc6rTvDiOM0anNLCdqzz5uNvZJLSs6LF5ssylcrviWAOpyhuF
	 3/b9RWuvjQPcEq9YXVcFx49VvKzzB8BK+uNTpgVVcaJD7NB4n8xS1kgOyi/hi8/+k+QNF
	 +pvgcRBRKO3qOTIjAqcmSEkSh/1r5PG+I/wb3JyTBWMFPdnF9tEioxKigXdXxhe6IGdeC
	 RUhV7Nt7EoEOMesk5Nuj4xbaMCmmeH6PyfcLpU/adCsuGbbrWcDbMURhP808WtRPcyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="W74V/tK1";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/oS2zsf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FCC606A330
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 09:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56FCC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W74V/tK1;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/oS2zsf
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kmpx308020
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 09:07:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xjeN34YYJdZAtiSD28nhvCIqnVJJTk+f8jRG+DQpAHs=; b=W74V/tK19jrUcNPs
	AYlts6lRwCT7zui65sW42JcuycWW1NWHds8gDIS0muNj9PWUi5T1uzJ3NgK60wOO
	nd5jaHrS5qoAhjf4OlOtF9jq7eE4uOO2rPzJRX3O05Zh2uKKQVgbUJQs74TCBXeS
	4mF8RTaXy3EqBqy3ff7c2seey5RkucAccM9G018UbOr2DAyWTyNZ9foFGncxcmsN
	7Wqa78IjIN8cZ6VF46UfvMuSZ2E+AP3owiNgXHbwErirZ6tWF6ktnFzWo5Pijkou
	OWm24LtZlWinQBJLgQbZVhfmB0WBBAENM2N9vkffEmLP2weOMEnpmBahBb8Je9oz
	A5Oj1Q==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs2cwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 09:07:14 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5803a596f1cso845862b6e.2
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 01:07:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798535234; cv=none;
        d=google.com; s=arc-20260327;
        b=jbRHhTtuDRN6+Scej82ibxqSqcSqQFUD62aho1IeNxzRf8dciCbJXXJq5KwMISA8gs
         Zy+qS57xpFiGV9WXqkpxCPzUsVypymJ1oA7mOBg9LG8UckDZ4sXanz3Q2RVfv0a3V+zD
         a+crh1QeVghyc9JN51UQ+PLQIbCnUT8D9MmvKhD1EXn5LzwYJZPiDfepqekP0A/agNGV
         gflencKEHKiNPhs+dMAR1Q7EyrTNQnEEjnl3q3Juoa/RGcdcJIOxVFuytH1tnHp8W5dE
         nUY/du3F68+FrPMjlEa6OlLjZmAZGfJUUoo+PqDiNv1HmzBFlt3hTjVhQb9Yu46DFfxt
         MUTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xjeN34YYJdZAtiSD28nhvCIqnVJJTk+f8jRG+DQpAHs=;
        fh=AD5RwyI23Y7xKmcyoj4+WtowwW0FLUERQr4UEKBkLDs=;
        b=XHFwkJIc2/PczRgBIzhlVaAQ5QiuXL40bpuj+2Z+BFXM92LvPnlAy2z4qm2YZ+el/C
         YOgKwx7QBpBxVL7KtQfMMqAgDBdG2XxA29LeVFc5gRUlzYJEJfR6Xm8gVS+LaN/ujC0r
         PSLCqptIrjtI3k8kqObzrEuyRvEiTxXNZZ9zeTL/bJpaZDMGlLW3MqTYnbhA6C2tTc71
         l8OtKjEQGQMTb+ldG0J1gMbwl0VtFSHsb+S0EfzOojLZrjVXuFl4BhowtXlG4ek8ADvV
         39512l+JOGnQK1Htu8RL1kd8iRcRQjYajirXbl228fdKdEVGBPNgtdbhGTIkjST8atEH
         ew9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798535233; x=1799140033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xjeN34YYJdZAtiSD28nhvCIqnVJJTk+f8jRG+DQpAHs=;
        b=V/oS2zsfOWjLqk3+VuUihtULpcQOFEH8kppsLfdZCAhrKhw+AwrIILpZ1glwD9HoCk
         /kNzYpU8RT9pJr3B5XpLT+MGqKxcVjtETR+Nak8PvOeleOhYJgQdDpxFlLw0AJxHcB/B
         LqA4wgDgGNtHGHI8demHpFPp+jRk1t9Q5v2urRa1mTrf0/Jex5KiETjGu4Qg/00LFwAE
         acEH0HgBGSxwmRHyqJGxbmOquwAQ6BRNrkXzB23qZuzeOYv1EZUi6ZQsuQYeULoD/ppc
         pfpH7wnysDavOJgbthNqbTWw6AHc8YBjzWnrF/n+QXbSXoDNF4vZeDGashDpdsqUOf0Z
         Isbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535233; x=1799140033;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjeN34YYJdZAtiSD28nhvCIqnVJJTk+f8jRG+DQpAHs=;
        b=l+NlgGdkk6fL3B48y3HbQ+rSfo8Vke9LRFIeeNV1s9toBc09SWTd2BrfseiDPWzK2s
         7MVv2Dee1L6oONjJzbS288jz73qth6tsE0sGzg8O0Q3rPiQWzN9sBpIHMLD3k4+Eih45
         ACK1Kn/0YqYWRpLLUKwLMaaOVpsQ9WaBiQfwBqRRtWpqsOyV8chkBgfS/vnTgmT+kJRJ
         ElNzHNwwjxwh8bUZFHcvjcO3Ph/mJLOA5hcIteN9zmePTE1/bk86hT01FaV0S+q9hi8A
         kg9sw/yHOIGpKBazrOs4P+D0qrQagdQUi8L6urtCc+AxQev5NboahiYiarCZsBShKtVa
         tCAw==
X-Forwarded-Encrypted: i=1; AL+hErGYF8gmXC9qoVdyrum1SmxCGNaKVGNXX9hSYTzp21ae4LkWPB5C9LFEt4xWi6pO6WTzaxHkq0ax+Hc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+ikr+8pz2VxyTe/GB8vd6vcJnat2qNb8i79zNkeOtKMvlfzev
	25akHYZzQXrkZ+M2iVEpVhAMy2qCApm2P7rOpkPoAdT2i3+qDRt95p3Qi02Tl8W7HiOJLJSFbZ9
	E6Qja3mIYmXdpD0NzsohaIOvu069KTZ1vI9kPQlLzDjowghZF81aQFi6jktPnUCOmyrepYIC/dq
	iXbHyAkbNDjGwBQ8EWjhIrhPwx4ML4uQeiBEJhUzNjaKshDU3O
X-Gm-Gg: AZFdTZcOMvsRmOV1Ko7kwd787leDq6tOO3NzmUrP5CseqZAJA4Aqb/VBSrEue3QybH+
	DKJxD0cPKrLpEOUtx3lIoh8gajDkRvYoc+8XZtUoc7ZA2Q6evDgLl9GBO5ohLFSH0P/EOV1xHv4
	oYoc+dC8QG6q8QwzQMMaF4Hlv90UbHHAvcgQg7T6j8KvFPoWaPE/avkvWwRQ32cZtW1rigMw==
X-Received: by 2002:a05:6808:4d0c:b0:4b5:7880:14ef with SMTP id 5614622812f47-589a494d862mr23112963b6e.6.1798535233644;
        Tue, 29 Dec 2026 01:07:13 -0800 (PST)
X-Received: by 2002:a05:6808:4d0c:b0:4b5:7880:14ef with SMTP id
 5614622812f47-589a494d862mr23112936b6e.6.1798535233152; Tue, 29 Dec 2026
 01:07:13 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207095840.3960284-1-saranya.r@oss.qualcomm.com>
 <20261228100827.1165696-1-saranya.r@oss.qualcomm.com> <2026122850-placard-wreath-eaad@gregkh>
In-Reply-To: <2026122850-placard-wreath-eaad@gregkh>
From: Saranya R <saranya.r@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 14:37:00 +0530
X-Gm-Features: Aa3M54qyNnPeNVOQNpjstsUZDo6Dfw0mjo5FqpSxATRhkfcDxaBts-p4FuAxwy4
Message-ID: <CAAw7ZUfpnX+uoxP463bdipKGsPjypyn0FqdF+ZLPav-Ktco2_g@mail.gmail.com>
Subject: Re: [PATCH v3] usb: dwc3: gadget: Fix spurious suspend event during
 HS link training
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX558P/4I0STcR
 wCOJdIwKUqxNM6q/POVBNtxwQiSE4VPUu1FXEsbdDdNwF470VQGTRT6RuUjxwXKcMKet5XrFJiK
 BYY3eWGSx7lUTf4ClP1C8oTw7QynUxo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX2UQXmooKxkA6
 7wLQN/uB7QOVg2S4eZktmxTWSFd8J/bZt8AdFYBKqk1IMI2gQBERW9umpz87SCkf2auUSaQDcbX
 SfENcjYefjWYZ2Y6OtbDVvffNTGi0cZC32ElT1uR7n+v/y9hUJn28aa5bmk5TrqRv5bbgHg6jAI
 zllxJRphomcBryOnho8jatjDaJR4ws9NENTj0FGZLogF7+3pemLQqUywYJLqrsJ9lMnxFXE717q
 MqYXPfKioZqI3dLnStgHixYl3Ui9XKvn28GVWhVYFfn50Hou5u8Cy6CDMJDTr1YQtm3+YJVG/dI
 uZGaePtlEAqHTP47kltmQozkTyDTrcST4whMCFgo+YpnjUUVgPRfkDT+HP4c1MogDC18xdLR+rc
 sbCuKafq0Aa00rFNZYFldDVl/av7OJYjIsbyJL5kt2GLgYKkDjFuB8/Z8XXSFtTOL7JgzkecKrX
 0Yg+hm60oBM9lrRvo1w==
X-Proofpoint-GUID: m9ZSTALGeZN3hO-JXoYpvuZ96RonDcy8
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b337842 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ag1SF4gXAAAA:8
 a=TQ3UMQNWF-3TvaPsMRUA:9 a=QEXdDO2ut3YA:10 a=TPnrazJqx2CeVZ-ItzZ-:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-ORIG-GUID: m9ZSTALGeZN3hO-JXoYpvuZ96RonDcy8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290036

On Mon, Dec 28, 2026 at 4:21=E2=80=AFPM Greg KH <gregkh@linuxfoundation.org=
> wrote:
>
> On Mon, Dec 28, 2026 at 03:38:27PM +0530, Saranya R wrote:
> > Greg,
> > added cc stable on patch v3,
> > Please help to merge this change into mainline kernel.
>
> There is no context here at all :(

Greg,

Please find the missing context - This patch fixes a spurious suspend
event during HS link training in the dwc3 gadget driver.
Patch v3 (with Cc: stable added) -
https://lore.kernel.org/all/20261207095840.3960284-1-saranya.r@oss.qualcomm=
.com/
It's already Acked-by Thinh. Please pick this up for the mainline.

Thanks,
Saranya
