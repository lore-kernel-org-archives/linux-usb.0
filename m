Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.10.4.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717667;
	b=bcwer0K8DAp7BYy8mo9Y8uOz7n3ZRHdsQbFRe0Dx6JTGmdEw2eS7QvDqa0gYODLNWHv+
	 vhwMsC6x3/QVLYlrNaH6wjpDTmmsCaZMf8Sv4dP8TBuVcUB4PKH0fbpIFrN2SUrf4OPUK
	 HS2V13IusNRspw2trkFapcG2HhfERJY8aJnCD+YY0s7mwV1vQ6VHShAtsbYELlalVX3u6
	 tq3ecVyGV5Bzd/Qc2LhZhRVxMTfoPa8oSSarReMJYg8xu1HBA1Tsd3Bd1QpD/GCSUZDVG
	 HwudCSTB3f64VGtozpv0EIyeabfv5HTd3HO2fpzm4fHZz3qtHYb2AUQ1/+l3Ioyhx3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717667;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-TM-AS-Product-Ver:X-TM-AS-Result:
	 X-TMASE-MatchedRID:X-TM-AS-User-Approved-Sender:
	 X-TM-AS-User-Blocked-Sender:X-TMASE-Result:X-TMASE-Version:
	 X-TM-SNTS-SMTP;
	bh=qkFHqfox3j8kc+wLzVRJMvHA0qylfr2c0EVcP56Ycv4=;
	b=P89rwQzS7UQzBdyC1AL5tMFubBFlMEiyNnGKgH81hDUH211IH84OTuufOEWXO7dyMXCi
	 uWLJdB2I+EK3P2qCK938JJnb7kY1XUEypwlMfotGV3SkVMCcMtA3S6klFoLQCXpk3dzFd
	 OV/iIL7JTROyzUd0awdxndr+aoSPNe+gau3H5y9LWG1loyItGswolXR6zRosd8uh5fNeH
	 DEc+RJp/3vz3zlRcZ+oaAWt7vyY38m3MY2PrNwFcQXKaWV7tr5tuHTHOCnVJqs5KVfQK9
	 CmQ6vXfUawWZA9uAxrTKIJaoc6pWc6is/Qk1/JeUm15KAExbUEnZfDceP9+fJhUTD/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asmedia.com.tw;
	spf=pass smtp.mailfrom=asmedia.com.tw;
	dkim=pass header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=JNIy6HFy;
	arc=none smtp.remote-ip=103.10.4.13
Received: from ms.asus.com (ms.asus.com [103.10.4.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F410D606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 08:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F410D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=JNIy6HFy
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=asmedia.com.tw; i=@asmedia.com.tw; q=dns/txt;
  s=asmediacomtw; t=1796717666; x=1828253666;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=V6pS4MJGcJkcwTb0xilcLFpoZz2bd+V09sRsYisgPDs=;
  b=JNIy6HFymTVqQVav62Cq2ymZ91hSQf/1vTmAUZF+wb4aXAiVGCdJGJov
   oj245IAxox0BuBgi708VXvsDKrV82VuW4KNR1LUp7zBSIA/pNP+Mc9qU1
   Vtry3xwULFx+m58FA9MY9vjX6J1xqJt8uIVRZ/j7Xo4KvrX9BKnndwIDQ
   M=;
X-CSE-ConnectionGUID: veBa23hpS4SHdNHXl5jS4A==
X-CSE-MsgGUID: Z5e94SvRQ5aaMH6uBek4QQ==
Received: from unknown (HELO APZA006TMD.corpnet.asus) ([172.22.47.66])
  by ms.asus.com with ESMTP; 08 Dec 2026 16:10:33 +0800
Received: from mymail.asus.com (42.79.170.182) by APZA006TMD.corpnet.asus
 (172.22.47.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 16:10:31 +0800
From: Szuying Chen <Chloe_Chen@asmedia.com.tw>
To: <bot-gn@proton.me>, <mika.westerberg@linux.intel.com>
CC: <linux-usb@vger.kernel.org>, <westeri@kernel.org>,
	<andreas.noever@gmail.com>, <YehezkelShB@gmail.com>,
	<Richard_Hsu@asmedia.com.tw>, <Jesse1_Chang@asmedia.com.tw>,
	<Yd_Tseng@asmedia.com.tw>, <Chloe_Chen@asmedia.com.tw>
Subject: Re: thunderbolt: ASMedia ASM4242 nvm_active reads return data from offset/4
Date: Tue, 8 Dec 2026 16:10:14 +0800
Message-ID: <20261208081014.4723-1-Chloe_Chen@asmedia.com.tw>
X-Mailer: git-send-email 2.48.1
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: APZA001EXB.corpnet.asus (172.22.6.13) To
 APZA006TMD.corpnet.asus (172.22.47.66)
X-TM-AS-Product-Ver: SMEX-14.0.0.3239-9.1.2019-30368.005
X-TM-AS-Result: No-10--7.307500-8.000000
X-TMASE-MatchedRID: L8tZF6zWW2pxHKHpX0oMchhvdi92BBAuGwxxzEahB/zHfyUpB7idF41R
	S8lHOqvI2Otu9g2VXrM6G1dA68i4b9B64997wW57pKkqM2JIYKMk7i6B9616/EEwlAH/PleehJC
	WyhVtoquer14xIz/PFMl4WkZTCLUZy4Zo0d1+xmNLH2YCHEpiPQYDI7xQ/B/99UbnasvQBy30vv
	MhSnm1DAIMvX5A9/SwyrzRjZhtElOvngkjHjojpAqMtasBG2xzWa6vTkKxwrLRSbyPS2HFdyJsZ
	0L4JGotA5sjMuzcYBZ5MplrLPgz91YdWAZtZZgo3fVDhXYetuJaFa10gnm6znyRwRVpyYR9eUDy
	QL+e1L4=
X-TM-AS-User-Approved-Sender: No
X-TM-AS-User-Blocked-Sender: No
X-TMASE-Result: 10--7.307500-8.000000
X-TMASE-Version: SMEX-14.0.0.3239-9.1.2019-30368.005
X-TM-SNTS-SMTP:
	CF7CCFAC6A10D1BD4DCF54662BD7D8894CA6A429BB3C3AFB2BC7BFFB8D1BB4B72000:8

Hi Alex,

Thanks for the thorough report and testing.

> Hi,

> On an ASMedia ASM4242 host router, reading the active NVM through the
> nvmem interface returns wrong data for any offset above zero: a read at
> byte offset X returns the NVM contents at X/4.

(...)

> Two questions:
> 1. Is byte addressing in NVM_READ expected for ASMedia routers (all of
>    them, or only ASM4242 / some firmware versions)? Szuying, could you
>    confirm from the ASMedia side?

ASM4242 is an ASMedia router with NVM support, and it is confirmed to
use byte addressing. 
So the change only needs to cover these specific devices.
(DID_0x2428 and DID_0x1428 for ASM4242)

> 2. Would you prefer a quirk (like quirk_stuck_pending in quirks.c) or a
>    vendor check in the read path? I can test patches on this board.

Thanks. Since the vendor-specific NVM handling already exists in nvm.c
(asmedia_switch_nvm_ops), handling it there works for us. 
Within that code block, we can distinguish the device using
'sw->config.device_id' (DID_0x2428 and DID_0x1428 for ASM4242).

Best regards,
Szuying


