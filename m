Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586474;
	b=y0VfWFHv07qU+qhP0jz1XP84mqeAj7zcNB0Y/s6SG2tFkbp3b/IENzsrmhKJpS25HYgm
	 +kAmbtESeKHWhBNcmccKOpeN8RqnwuEwRTuaehA6YOR/JAjVLuE7G9f/UnSz8+SzIDlAn
	 IzZiqSkxUUqtfJUD25m3USTYWMLK/wYPR1CIImwlNLenM2NUc8y6rjAKCjoi6RfICQ9ss
	 lI8g5ZiiWVLvTLkZRLzj0gqpq9tloDMTzpT5XMOMIsM0R6/HTVCdoI0fA/88VEQQZNZ3d
	 26d+i7l7S06ip1dzPFnncGVZ6uAwDOkFt9BRndhXQSDY8fGCnLnTuRlg/AXXmz2cqgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=;
	b=u+Q/BRCiGDb/9LT8sAHGjMK97dxoefP0PVV5bxp0UcXp7T5jIBZsdzr0Rddnh4EbYKVI
	 LEc93efd29lwTeplKKInSwW1ZkL0IbA86Gsq+fr1/qzV4zkGGxhXto/xXvKj21so92b/V
	 A5yZyIBTPIypnSTfqG/9ACgUsbOkz7mGG1sNH8AsUo6HJ+HnTr/t8sYVh00cB87aaeTlX
	 /dCWjr7ZBLaQQixDnQRD1943aSv/X4hKQTqAPPwrIcdCefqd0WiYta/0A3eiv7BPasWay
	 pjI2VrydLT4CDyJyKh7tLMLjF4KpjpJreunCfQXW3IriOHEqthZP6xlQdqdc/i0/Shw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cz57CAMX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKcwcXnE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2584606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2584606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cz57CAMX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKcwcXnE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QCVv480264
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:34:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=; b=cz57CAMXl0RMor1U
	g0BS+LOT79pGYais1unXh9fMeZB//RuFdBnjmgiIxCpfJeXtXVTV6BwZjofYaYgO
	8NrMlyqKVZgwSwaPwJB/V/7IVaLaPMHBHuNQaSHUNP/QQfLVYCu7W3q53imiwR5D
	ncq2aghpAerw4CogN6N01PqM2SemvIgWDzwZirncTBDniuZLJNa+s3Jg+2V3gwFU
	uXx81XfHiDnlmsH427XsEso1eWIZbd2sBCfJA37ylDwuwN/bLQxzzj+4akxBXL8Q
	N6FPS4NbMe3ElsIY+RhZHCUjFrw1r8bOv4y3rt/XDjREI8i0E8UlZNWaH/Dod+U8
	1hb+xg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7haytq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:34:32 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e8dbc494bso43162485a.2
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 01:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586472; x=1798191272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=;
        b=IKcwcXnEdhUc4sFuW38g6FyVvGXUaF/AO3UVIyu+ultafjE1fa3cPu0UOdpXlSH+hE
         3ygO2LgFXQSAV73ctmp0LnAJVEPe6nixnAuMbkhMeHUbBl5+o4hKo9I89vpdN/CpqqF9
         iP3SGoMeAv/dS5vsjXAmg90N+GddUN/H3hKXv1wjqN+c6a9N+ltUBkKHaDQQVnMC9kgt
         Ma+M/i7Bot8vZ8jQGB/IunT6clo+swYbAEi3c+G18TC7f+Uwzsqhs0YdhZa0TGGVANna
         TRrxzV8jFn40f20tkpzKh0q2gaeOXynwrV/GD7MTENX1KzaeKVIE9lj1FzOF+y8ewsj/
         0ntg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586472; x=1798191272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=;
        b=dMfT6kcd2AXqto4xw12B813AL76DpPUufbdBXtk+ARqhL9cPHyYhyJtAER79PbT9bx
         6jjcG7sdimRWleHZjLWzZTx/SCf8y5m1gExqJfsJVmVBa8OYpJNikzHeZYn5NFXuukC1
         z5f61bXKszbUDuA5ohVL123rzfoDn1evtRI8CgkitkjUpil8wLWTQkdNEJ3+OqBCWNZE
         BxwjfB2Xwcxf7xwqqMspBj6EeJX3Z2vrCXzLCYf1Sj4/38RkhLlq/cON5iPkly8M94Ru
         PTxoGUNeF9bNSpT6my3OcyTZeswIKkIIggzXyxTBf9RJWS2/h0/w7fUDT7nhXjKDaQZ+
         vDlw==
X-Forwarded-Encrypted: i=1; AL+hErEcxKuxDJmwAFA0wabGBf5xuMJS/44MM27MF3dqoKNPHOlme4qdYul72Dvq+eP7NGW8zD1k0GuLgcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwI3N/A6ofk316un7wDg+5HQm18ZzaKOCTGMlyJnMaIqIVmpF8
	g2lohRt4us84x7kbp7YT2FYLvj05xhgrgOPPUpyGoR2nHBew5iqw+TgNj2Nqh1w9c0ZffIgp3o/
	raVqqWDWDr3iEVzHt9iI2TW3ynishX2L2MzGsJcPp39CKXwWOe618XPOTK6lPZlI=
X-Gm-Gg: AZFdTZe7QzL/buRzHw9aTf92J1LHLLDUvi2wp8GlU4rPs43v1U2rI0r5JZ70Yofpx5b
	J+8Hl5RvFayRYKIgtv0KlK1eC6/3admvlHhp/9BgI4MXdcTCcejCjZDaOsRcL7O4de2EqwfewXM
	cZZ4g4QBvjKh8vop4nJjMyH6LZ4H2U9dBa881/8zsIwMhDn0Yoya5UfJg809C/0atlKo3h5hYbe
	OvpwjYAbgSQybk6mJD7XghhWKzCFTWZkM3ZW9hQyXGjP5v7GySrdKC3lnx47wVAi7GWoaYqVkp2
	Q/ys7zoMmbznVdQ0sWelyxnuhIJbs764OLU1sBl7tmZWgPwle6HPob4lGLWU9XpKOnL6whGOFk1
	oL/oBZUtR4gr8Ovf8m53anqH1a+ysNuZlfCMnpEaygLXbuo/n6zfpTk9wsVBwGV/uNm1wun/0Q9
	FuKxeCXA==
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr849227185a.3.1797586471919;
        Fri, 18 Dec 2026 01:34:31 -0800 (PST)
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr849220785a.3.1797586471002;
        Fri, 18 Dec 2026 01:34:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c77fb58esm28804966b.47.2026.12.18.01.34.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:34:30 -0800 (PST)
Message-ID: <3d3f0b68-47b1-47eb-8021-20d9853f9553@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:34:27 +0100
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
Subject: Re: [PATCH v5 04/11] thunderbolt: Walk router subtree for
 rpm_complete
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
 <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX/yTY1C1CzGx7
 BrGNwmU9nY61w6mdeZCGy6I0FJULvC31rLAK6okEhmtS8EHBV0Si1nLP1lP4vx4hl9WSuGS5I/a
 blbjOX60dlAzpNJZ1oTZ0s5OJpDDch9bb1B/2DZ0H7oryMwjCo6mW3k8snNnCSJz7r7+Vi2UQ2k
 4XYpTsZfogYpAs/KjQ+DsEOJ/MY8z8ToIiUP1O139tD/qMwmNanWcgd0qOM7d8692xjrLS65fLX
 2OyWr03PLk+lGCk4fNxxWJK9eaVjTww7Z3Q1fd2w8+rgXNanxeXdwMYLySPg03qKLcjIkBRgGcV
 iKdCu2t4TdawkuLbWwLAulE58irIeZ8WJrn7aLBLTJh204928JrfJzeMxzlZNVCH4xYJmN+YbGi
 ksuyxsFPUPxJJhy0lA6IXuzdaREU1o9Dp+9A+81diY2TyelBpcQUdtz9f+swvszw3bKJm4S3sFn
 fhqeQpCslA8+CVN8MhA==
X-Proofpoint-ORIG-GUID: sjY01Ov6kYl1tWK3JlTAXo4q1LorzfM_
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24fe28 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=PQ7mStBXhqnSbPZw6d8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX9MW1v9hj0eLT
 Maauq+yRcEbiBZ5BweX+q9REWUyrK4XVBKiwuQ2E0W0nySJAZh9pY3yWcRv5wx4iJrO007tRsLo
 bi//JnDrq0XnVcTNGYZ+gdDu13SQCJ4=
X-Proofpoint-GUID: sjY01Ov6kYl1tWK3JlTAXo4q1LorzfM_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, remove_unplugged_switch() in icm.c traverses all devices on
> the bus using bus_for_each_dev(&tb_bus_type, ...) to signal rpm_complete
> before calling tb_switch_remove().
> 
> This global bus walk has two drawbacks:
> 1. It traverses all devices registered after the switch on the bus rather
>    than specifically targeting the child routers in the subtree being
>    removed.
> 2. It creates a direct dependency on struct bus_type tb_bus_type in
>    icm.c, which would require exporting tb_bus_type when icm.c is
>    modularized into a separate driver.
> 
> Update complete_rpm() in icm.c to recursively traverse child routers
> directly via tb_switch_for_each_port() and tb_port_has_remote(), matching
> the pattern used by icm_unplug_children() and tb_switch_remove().
> 
> This eliminates the bus traversal and drops the tb_bus_type dependency
> from icm.c. In addition, since tb_bus_type is now strictly private to
> the driver, move its declaration from the public
> include/linux/thunderbolt.h to the private tb.h header.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
