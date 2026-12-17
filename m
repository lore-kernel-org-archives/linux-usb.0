Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543788;
	b=osa4iwukC1kkL8djoOaNQqc/PiwcqDQzI+gIyFO+G8ttuOqPZqa3/AfRNzJF4d19W8/G
	 wttlTW4btbfVEYblNJaKjuTnkO2CMBXJPkl+fhFl3H/+MBN7j7VOl/WUrMZwNraUBRaHd
	 BtNxbmH3NPIdyMoCy0KcC8IAN17BBQj04i1YzpFxhAgJ5dJH1jZTTXdncDypri3Dvld1z
	 RoKgytj8k2ZRClJBlGNU0BjEwNP0AK5u9nFU+6OjYtXHSE9NuyJONeOCV8Az4NE+HUTPZ
	 hu9icANcES/gnB4NEz/O3sMGJYKwkA4iNgp8UGPlxWMsS7yg6ks62keWIIGZrs8iJYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=;
	b=0Igkd6tUPtBsjnetvQvvgENrIFlDRGD9QGnkf20EHnFlCNUnjXEENR3MvFZexNMzXCps
	 k41lvar8HVOqdQ2r2ex5HNbxs4BAG/+xT3p6UeGOMQRTnG7JPMVYq16DYDJCONZVwe+Hs
	 cTpA/k3aPK+VAzs339HLQPXDjpZM7SRyTSANyW4bFbBMFcFzADK5CpmkJ8PnfLQyQ28NE
	 ZNe+iuz/ijGAPIpac6JuZ7wt1laqRoGhmh+lCv3ZHvVjGoZge0Tj0zdBCHYg6HsBfMAyb
	 nJSarVhzD7ZbWmwesiP2YonYHMrEQTSaHjEVCUBfrtvdjH0F0FCZmXJwB7OkLZGKiZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iy+LJxIR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlLNiiue;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AB0606A32E
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 21:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AB0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iy+LJxIR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlLNiiue
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJamLM1236830
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 21:43:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=; b=iy+LJxIRY4zkqj58
	AkT1Eiq4QfZMhRcCRosVSKHGIqDtpoqMwT281ekJYk1N7fykPpqnsxh/Rg0JFBwu
	6oOyTyoJWRW3QgSGrV91CHUnwvWfiXUKFTG7qncqd5vggAL24nmu1uwZN8xmnnis
	CxMt1SEq/gwSKQEToqyzJA0QxC7ZFg0Gdb7FJtLU1fqr0w+stMFMKu9H4VtBHga9
	TfP+cvCQz+Pc54GFJlJPsR1h3OjLnPIjPxDWRfG04qU4Ga1aiEBUY1HCv1TVJMSW
	AHBcfI+Wv55bvalM1Dogk468+S3Tv9/DdoAQaeKdU6GrmFCu8k6ce7y/lbYRedkt
	gKAC0A==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s2syu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 21:43:06 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b7c13ed6a6so19109457b3.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 13:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797543786; x=1798148586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=;
        b=VlLNiiue8Bkk87O0qOCul9PL57pyaeCMlr4kJEuMybp24v1V0MhcQJ2mmqk+7dfXE+
         NlN3k8droJEMUH6v+mTIFe8d8/pb539cOZ9/x4sKOKl5hMo6nN5TT0nZUSTbTA7EEQ5H
         h7+ji4rpwCssd/+iWnY1O3ZtpypgqE6xd6xOs8tQiIBf/fDnc/22NdivIDr8nMJ5t+ma
         INdbV3BiFD535iTsyXFNBsvTPaw6cQ0KX8fG9hMDmxrpLgp+xLxhROJfSDmsPduV6ZWY
         Cpvfuv7r2BuSyKRH7miDsJCBr4Ase2Ia+dXhvxO57fwFo3mE02cqfge6ikZOTO/j4RRO
         Nf7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543786; x=1798148586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=;
        b=Tn+KBOGfaWj/ZWyC1HTYeSbSuALdSmDN7cYNaKLG5BzyKpZR4NNIZ5CQInp6hbZ2FY
         CSO4FL/9nk4nk+dBbPpa+ouws/UQ9ssmEff/YkKQ4XwvD4KOTXSzKLdl8JLqGHVDJFZ6
         LNZrzxeFU3dEoCzeYsDGu40wsTYyxo5bx88dq9xT0ZC6xxSSXV4q1YGt+UqdT6pOsmwC
         atnPruvc7uGLUnj93ilscEbWLlSCk1IHcV42svuKEtX848yyBBaUPUifCuhRL54SosQI
         2mvM7+cSWQPsZDRQPlzuU535czBZEs3n//vln5kTHvmxZtZ4BXg5J/eiB+sE/xVDnIIR
         eTSw==
X-Gm-Message-State: AB4q+uET8PkmPXUFoLzaiZtRpHdb/lEdo/vf4dJ7uEf48rPt2o+iCLA+
	1bie3bKhul4sZ1/aiWwaa7QtSdVlu7FyENSDvFr100jUq57tpDp7USwriBzC6dw7FIlNcj6164z
	Fc5ZiGnzhyKiUlFw8uJboQBTvLUaUfEkN4BCqsD/XM+ZUyaKoGcKG2WyEUvU66xQ=
X-Gm-Gg: AZFdTZfDRT3byVWT8ao3hoVFoMrjHEvsM9CJUYGJH+PeAs7kXYyj+j8mQ5lyUBenLgO
	6OT/sRIUPAiLqOO+LBvcLwLtw9GmGpSX90ou3H8yJlsThOAyuYthkXz3EWUyEFpUDZZEb+1bjqf
	Jr5DKrsD1tBBG89pn5BbCh4Y3fkhMRHwGfxLoeJKhE7yqkVjtc8pGTtLZA9ebDE4pKTWTUnLX3q
	uqsqjfJKJQeBrSe1SQK4NMjgCJrxBo/4ZK17vNGGwJqNPm6gSrl7cSob8wR8zXZi0bmSZkfkb9j
	J3B3mFMPvHxDXW35pEIvrV/EIq9Rz4iaB/f3DO4SKZhjgsbSqWxgudJSyY4hKhZteYqA3ZmPXA8
	JbmQtiaTtVAtBjYUh7Ky47mvRka7Av6afST+91zeE6RrLdVIkLzywsvjUmXcu4q54UN0zU6WMV6
	k5ATlrnri2AhRNDmW1ULqY4L/mMgS0SOndq70GaOCw3Q==
X-Received: by 2002:a05:690c:c511:b0:8b4:c9f5:523d with SMTP id 00721157ae682-8b7d89c0648mr11505927b3.19.1797543785669;
        Thu, 17 Dec 2026 13:43:05 -0800 (PST)
X-Received: by 2002:a05:690c:c511:b0:8b4:c9f5:523d with SMTP id 00721157ae682-8b7d89c0648mr11505817b3.19.1797543785129;
        Thu, 17 Dec 2026 13:43:05 -0800 (PST)
Received: from [10.71.220.122] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7d57f799csm15453457b3.31.2026.12.17.13.43.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 13:43:04 -0800 (PST)
Message-ID: <6f18c41c-c978-4577-b10c-620f7216157f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:43:03 -0800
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
Subject: Re: [PATCH v8 1/4] usb: xhci: sideband: fix ring sg table for
 sub-page TRB segments
To: Mathias Nyman <mathias.nyman@linux.intel.com>,
        Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org
References: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
 <20261201-16k_offload_v1_b4-v8-1-aad08c457d7e@oss.qualcomm.com>
 <da3e53a1-1928-4681-be07-7c21a87d1caf@linux.intel.com>
Content-Language: en-US
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
In-Reply-To: <da3e53a1-1928-4681-be07-7c21a87d1caf@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 4M3Pm2cOZ5I7QSgO7O2Nod0m3ZXXBKPz
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24576a cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=AagnfZ7cAzwbSeKNqbUA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: 4M3Pm2cOZ5I7QSgO7O2Nod0m3ZXXBKPz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NiBTYWx0ZWRfX7THy5llwzW0P
 I0/zRSW/x4INV7ijwaR74raK/k0Twnfw3/y2vQE13bVdWxes63sysjPPZAhTMOSBe9CcR5i8DfD
 Z20GCAZvpXLagEzNYkDRydvYoD6KprS3SkG8Y3+3yvFSiWtzdiYFoXRuLRvS+aC9DlQK0nWnuYa
 rflek/Q+wF0Me3uscRa9hhvN6mRkL5RKgf+i6vzyRNd2tdOfUvbuzHX7HzNZ2iAcYbsAY3Cd3A5
 pTRJkdHsr6Y6E7Oud/R/ohNz6sa1OtPcwrIRiJhQa0RkUQ+lMCGu/oKzXRKbBSvoHB/w4C/2D45
 IvETen7VTWjryplMHybPHXE9DDCAvCBsH5V3rK27RAzpkU4EJMOuLnETgaD3iDSQduw5/0Y8H+Y
 SEjG2rJ4YFI/24KO7YmN1xpR0u6YTmITIa+Ejx6/drJS1Fc6ZyEJFY/tpdJ0e0Y/O0dtSLFgHHo
 EkZLFhcKZFS5/DC+DGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NiBTYWx0ZWRfX56g06lRwGze/
 Rv/6hkPcQj+ZWW+YU8ylf9bL/5/JMGnP6Vi7YQdV+yOWdb0aA6lbNpeiKsmP+D/bA7pRvDdlBSx
 3dLvR6jy5iOTyuAvQ0M/40oRei/zSN0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170086



On 12/11/2026 8:01 AM, Mathias Nyman wrote:
> On 12/2/26 00:56, Wesley Cheng wrote:
>> xhci_ring_to_sgtable() populated its sg_table via dma_get_sgtable()
>> per segment and sg_alloc_table_from_pages(), both of which only
>> operate at whole PAGE_SIZE granularity. Since TRB_SEGMENT_SIZE (4096)
>> can be smaller than PAGE_SIZE, these helpers describe a full page for
>> each ring segment on larger-PAGE_SIZE kernels (16K/64K), and cannot
>> correctly represent segments that share the same physical page.
>>
>> Build the sg_table directly instead: allocate one sg entry per ring
>> segment with sg_alloc_table(), and fill each entry explicitly with
>> sg_set_page() using the segment's own page, TRB_SEGMENT_SIZE as the
>> length, and offset_in_page() for the exact intra-page offset. Walk the
>> table with for_each_sg() so this also works for chained sg tables.
>>
>> Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a 
>> secondary interrupter entity")
>> Assisted-by: Claude:claude-opus-5-5
>> Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
> 
> I'll cherry pick this 1/4 patch for 7.5-rvc1 to get this a bit forward
> 

Thanks, Mathias.  Let me know if you need me to adjust/revisit the other 
patches as well in the series.  It is an important step so that we can get 
support for using larger page sizes in for offload clients.

Thanks
Wesley Cheng

