Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355661;
	b=z3UYGxAnZhedo01Y/3+Cz86NoHL/tWXdBE4QWxtFKdsXwBN7UCqBgTvVlFWWldI96NWT
	 8wljm+FwWrtL1cfkKdYVIAiJQZUOefk/+ta9VTtP/pPc02rUheEs11H17OYDG4+XQBFUh
	 XRtx8In2CXsks13uJ8pqjtK3RZnqlo+fB5lNOpSpsqRyG7axuubaPLmBJFcV/Rh7VkN7o
	 0HFNgqiudxoqoF3f3cEPGInb4h5CYiWRHHqjgrXUe2IPjLoam3YS6mTTf3rPvK6YYrSBd
	 nQ0WpXUUP+9zjWE6RScUzG9sNctVFOlFtGO3o4ZWJyUWtY4Qz2I3+QNFBeoZRbHMW6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355661;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=;
	b=J6Gks/Nce4kMuxAX1bCjIMtBKaIwQXLnQ3QxdyOpbGlXTE5+cSl+1jPeMgHDoTscxC4I
	 yYKgwg3SvynuYCSHsRW/W3pDhBpJ4f0trqSn2Zll0X9B81AjziyupHkz/BKPw4gUcCKWI
	 nc29fJMdJ8gcKei3aUALsbHRoTXHLwNOqXbBMDGrZwIycTp3mjZVP5M06XcyP9BhsPacn
	 8d5SEDYfTDOb60L3w1wtoqIRC7DuNrSlneHONP5zlNmC9Fhcc71lSBGgDBpB3ZhoD+jAO
	 y+ou4uCkJnzIKxrANXylWoEIDRCC19wcGPRvGUmMoMqlbnw+Oh5vBjPrffBYefUvYBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IUFHYoPX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+7NPYdb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ABF606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60ABF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IUFHYoPX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+7NPYdb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwcC51006578
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:27:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=; b=IUFHYoPXv2KKVRsH
	wYgIsdMOshUvPwASGQkcxuHDs1JXoZRfj2ek9AJO7MUDMjZ2ALeVKDE/M5QesHdd
	zDpzCpdfuJTWeLdEAlFgWUDqxdtxCiOBAwlE3hSAng1B6l8aLLIHL05ZpYia4xzM
	GGkZ9CZH5DHgwHN/IlEvUnuZ4s8tHm4tWp1R395OJJjLaj8WAZ/VTRR0X1zkxTxQ
	OGaoVgbejCeVNM3krED3Xgw5nPJPwSYEODW61UVGbnlPmjGd/MAss+cXa8Z07yKZ
	gtMje2PiklWCcZd179sWZvwdTezFVFcTqcy6Ud0EWZB/G/FGjXQN5GBJHvuhzyKK
	t2VLRA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgtmwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:27:40 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0282786c5so79705e0c.2
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 09:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797355659; x=1797960459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=;
        b=f+7NPYdbxMhNFlElQD9k2bumJWeuIMd5UbMkq1zhaWNnty1FPYxX/B6lyqY5xC1q4S
         WJp4lOvnBTX7Cc6E4QJ8GTgNvIxr1RL1ErUuNoIozl1feDhbI2cR5uAsEqSTz4INuvLh
         PNe1gBKrz1apmwzhm9nrS6bR48WanqhzaNsh2UQJ7HMbdA6aeD/ZccPin7ltyYg4bMWT
         AFAuKqDMOm5z9nzjX3ly6LPeDDXUiILsOEueYeoodBn/W/Xe8JF3q616RFVoyvhULPG/
         JUOCvZjeYTKrixndb57/CKKnO6Knz5NSsOb7SDMTkGovJilhedxoQQ37yMyLTUuKkmM3
         EUEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355659; x=1797960459;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=;
        b=O+3Z/wiYFgeBR4omcmquv0cunPs/L93iDP1FAIghHLn1sIWataaA0waNpUZ0NlngtE
         rRIVQLrEGm/H6WdOUk4LI1o7z5lKJVbGDa/vh4S9A9pyriMdGU7EXuwCYQ+ID0+rlHB8
         hPFCm2cqqQOWaXsrKBuJXrPdT7Mvt4OifFuaP14Nf6jNPnJ0fWUn+e0/0zHLtU879O/E
         bsnZ90+lhNgJoSeTBZ4Ldr03Ji8KrO5TzZjLEk8a/rfPVZxdNf65CSPvjfX0JrvmtGHF
         ifOukvAew3F6K+Uv6g0pS9qy9UHRW8s+AdtlqsiVBHTqk1l+q5cYks+LxZH05s/vEkNi
         Af6g==
X-Forwarded-Encrypted: i=1; AL+hErGLAD23aWgM9m1j1DOeHIOcKoVElh78i8fTlrCBrnrcjqXHlSsNEiKxDKuUDodp4C35zn8pExIJw5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1wkUB115/s+AbhB7ue9Uu05eJLpI/fCyjvpf5D6MQSdZiWeKD
	2dPk0sNYvPx+bp/Pg4RqL2fCWK+5orU36cx1/jwbdN+sxqjRwDDxn6T32B1EtST6614jwIAFDPE
	dNJ0Zqt6G0zxkrQ9Zi2KM1OzTyn1iULZtli7jdAHF1nzpGfkSeGMmU365Rde9BWs=
X-Gm-Gg: AZFdTZeTvK1ZRbW7nkdtrnLFFdvTI2juTQXAHe+ptqGear3pErVu7RxoW/gG5FnCW87
	WoJfvX0zLGsaNCbUhR2Lm+yecRonia91bsnYEh+VZyEkvd9LqJZJZP7KBwCTjHwTXCNVWYdhHez
	ZNH5zmpvLyIchn+wv2dDlmCq6qZeQvsLyH0TIFbn8DBiS0qugn4znvgzjIACqkAWs5exk/sldEn
	VgpdH/DvcTCYyksKzbOzl0PSPewc6DD/VrbBt53/6PztIWB/Dl2pH/KpbAStVjGeOLh8tXCx8Ct
	qsVw2IJaYpVDh8AjWdzKLoNlScwEjg1sV+6yIstuOn7Tt/1DTwmnjZNZJ6prrWjq53VTp10/Eub
	sTf0M9jnWV+k3HHqjEjVCxYEc6eprQrTjtPNZndfDkK/J8Uh/SX3ISQ6Btqmn6E4BWS7O420=
X-Received: by 2002:a05:6102:a216:20b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dbd0269627mr111523137.3.1797355659454;
        Tue, 15 Dec 2026 09:27:39 -0800 (PST)
X-Received: by 2002:a05:6102:a216:20b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dbd0269627mr111495137.3.1797355658939;
        Tue, 15 Dec 2026 09:27:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm972094a12.5.2026.12.15.09.27.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:27:37 -0800 (PST)
Message-ID: <b5f9834e-2e28-4083-9b23-e136cada9896@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:27:32 +0100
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
Subject: Re: [PATCH RFC DNM 13/15] thunderbolt: Introduce Qualcomm USB4 router
 driver
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andreas Noever <andreas.noever@gmail.com>,
        Mika Westerberg <westeri@kernel.org>,
        Yehezkel Bernat
 <YehezkelShB@gmail.com>,
        Mario Limonciello <mario.limonciello@amd.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-13-a9b45c69cd38@oss.qualcomm.com>
 <20261201083618.GV953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201083618.GV953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 4HqMqtmYzvGxaaUHmXg7Cc41tEp1MiDN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfX50G8IqS2orp6
 1/lk9o1iaIoZRenUmb/Q4B8ltRJcPdnb4qdT2P1V2hGtXTfKc9YIlL9gve9FGm6cB7w9tigp8LJ
 uo0dN445iJTGJ739WDJ/QysSi8pkBb8=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21788c cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=uDzOEVib7lFyEgTn5WwA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfX+FCEjvhIcZSz
 6cGVjNqolcXnUY8uhrwhqBC45IY+h3VjVv47hSShBcR/Otf7/23N9k0ht0M0h8b5f5L7bkWFhQM
 YbJoGsx9DVZU0YMA1UaTzJje4tuN5tttyJmW/4I2ohW1cd1RitqSp1jm8s9d/UV+HeN0QIAsw0O
 hblYrDHmthyk9FQhppSiCnc62Y1QtxTqYKtDP7+e+ItGw76us9codDGKvjL/LtBZW3ZFNd2vLZl
 P78ExEFD9l2JF6ifgx3CEWKRswrB1AkhvRqmv1XzUtoGcHNX9+8941CdRO2MK8fAn8u8SWXZ1ry
 Hnwz6In2WAbWPiI5u1lB8cnfOYz9dzbpt+x5Sr8SpiHpSW/rGRLA7HK9I5MSO37lOu4iotEfjPX
 vl+qw1cZetseiYNjW5XQfUdcJ/NvaMxU+CyoZLRVulvBrUdGqgZmNuTj3fCo3DpBl2x634Nhvdp
 fXV7lcMBOU6dq4O6bLQ==
X-Proofpoint-ORIG-GUID: 4HqMqtmYzvGxaaUHmXg7Cc41tEp1MiDN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150069

On 12/1/26 9:36 AM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Nov 24, 2026 at 09:01:42PM +0100, Konrad Dybcio wrote:
>> Introduce a driver for the in-house Qualcomm USB4 router driver.
>> It consists of resource enablement, uC firmware loading and
>> communication, Type-C infrastructure and power state handling.
>>
>> Unlike many other implementations, the power state of both the router
>> and the native protocol controllers has to be manually coordinated,
>> which much of this driver ends up doing.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---

[...]


>> +/* ROUTER_CS registers */
>> +#define ROUTER_CS_CS_1			0x4
>> +#define ROUTER_CS_CS_5			0x14
> 
> CS_CS? And we do have ROUTER_CS alread in tb_regs.h. If these are not the
> same perhaps prefix them QCOM_ or so to avoid confusion?

I know, I know.. The router has >20 register regions, some mixing
either backdoor-access or shadow copies of standard registers with
proprietary tunables and I tried to make *any* sense out of it.

"router_cs" is the name of the region that houses the spec
registers as they are (with the correct r/w semantics etc.)

I named it like this to say "register CS_1 in the ROUTER_CS
space" lacking better ideas.

[...]


>> +/* ROUTER_CONFIG registers */
>> +#define ROUTER_CONFIG_CS_6		0x18
>> + #define CS_6_ROUTER_READY		BIT(24)
>> +#define ROUTER_CONFIG_CS_7		0x1c
>> +#define ROUTER_CONFIG_CS_8		0x20
> 
> Also ROUTER_CONFIG_CS and ROUTER_CS_CS? Its fine if these match the
> datasheet but if you invented them then I suggest rethink the naming so
> that it's not that confusing ;-)

"router_config" is the set of proprietary registers housing a
couple of backdoors to a subset of the spec registers in
router_cs and some impl-specific tunables.

The precise name of this region is ROUTER_CONFIG_PROP, should we
go that route? (pun not indended ;))

[...]

>> +	/* The router alone can't differentiate between physical and logical disconnects */
>> +	FW_CMD_PHYS_DISCONNECT = 0x6,
>> +
>> +	FW_CMD_DEPRECATED	= 0x7,
> 
> This is not used anywhere so drop it (also ditto similar if there are).

This is the only public place where the commands are enumerated,
so I thought it would be good to plug the holes. I can drop it
if you prefer.

[...]


>> +	/* The uC is either down, or about to be */
>> +	if (!qcusb4->uc_online) {
>> +		dev_warn_ratelimited(qcusb4->nhi.dev,
>> +				     "Dropping cmd=0x%x arg=0x%x, the uC is not running\n",
>> +				     msg, args);
> 
> Does this happen how often? Is ratelimited needed? Maybe this can be debug
> instead or drop completely?

This is mostly a defense against the system being in a messed
up state.. I'll drop the ratelimit but keep the warn, as I
foresee the PM flows breaking a nonzero amount of times in the
future..

[...]


>> +	if (!qcusb4->fw_ev_rb_base || !qcusb4->fw_ev_ring_size) {
> 
> How this can happen BTW?

The former can't right now I think, the latter may with a
rogue/broken firmware, but I can check for that earlier.

[...]

>> +	if (next_entry_index >= qcusb4->fw_ev_total_entry_num) {
>> +		dev_err_ratelimited(dev, "Invalid FW event index %u/%u\n",
>> +				    next_entry_index, qcusb4->fw_ev_total_entry_num);
> 
> Same question about the ratelimit here. Seems it is common to get invalid
> events from the FW?

No, i can drop the ratelimit but prefer to keep the defensive
check itself since it's externally sourced data after all

Obviously ack to all the other comments

Konrad
