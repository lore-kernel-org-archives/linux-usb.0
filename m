Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.10.4.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977683;
	b=PT44WIdLinZdaQ/mIv5etHItbWAmWrQz86DlWWsG9sr6Z1jt/g0/Xo4nnjguZwQ82EcT
	 3pv4S81TYzjJ7IoK4QqV3aKk12GghQ2zYGwIlypjSk02eWl/1vVzTSAPuhMLFBDYTRoC1
	 IMvJmNOaJa0PzqehLxtsff+bWC79G4JIhvMtaLI7VwDUEhsoAliKZgN7aNEcVzHFemrv1
	 xwHg/otAMauVxH7xMwU4TY0olaSqTqGY4vxOd0gr1xOtHlump9JaOStoW9f8AX5NNz/FJ
	 7mEb+zlSSskbP8yVKIH36S9ZIRZt3AvOOcBNhZCC4jSECQX3yz5Nft3BOaP24APEA8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-TM-AS-Product-Ver:X-TM-AS-Result:
	 X-TMASE-MatchedRID:X-TM-AS-User-Approved-Sender:
	 X-TM-AS-User-Blocked-Sender:X-TMASE-Result:X-TMASE-Version:
	 X-TM-SNTS-SMTP;
	bh=FN4MQyQJlBG85o76YyNqNOLbEYVtd5lJAWJZpuxpaTE=;
	b=GglHk4pqtRCP55ebmAFPOcoBdexpB+WOy0FNE6XYHX7PaYE6bGWQAyar1rfKPSbGD51O
	 TeyGDI4RBOdLuVoQNHw9ZBnadYkKrVGratq4CzFYhx4Lbn9ys4TmVPv5s/4opBGMCHeln
	 qFE5L9qVknS+DsnA7MvWmEe9p37uoKhe+Gv+eroKXSiviYfHhHrIpb1lTevX2uywkvCyG
	 hY7km4qfmaDSmiepYh+rzpdBxD++JZjBPVjPlr5ByDlF/HGWJItl4CDcs8yXEEqAC9hPE
	 sXP43voYaKDo8bMNU6azwsqrluiqugqd+zhuKVhUMi4gOQohhAGEnWUucbb0I0XEfcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asmedia.com.tw;
	spf=pass smtp.mailfrom=asmedia.com.tw;
	dkim=pass header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=ZnJfHNMP;
	arc=none smtp.remote-ip=103.10.4.13
Received: from ms.asus.com (ms.asus.com [103.10.4.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEE1606A681
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEE1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=ZnJfHNMP
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=asmedia.com.tw; i=@asmedia.com.tw; q=dns/txt;
  s=asmediacomtw; t=1796977679; x=1828513679;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=FN4MQyQJlBG85o76YyNqNOLbEYVtd5lJAWJZpuxpaTE=;
  b=ZnJfHNMPlF6wd6oQzyKZA5NRurjimiYYIXQZeBM1WjNPspPO8RsaSu4J
   ov3Q1/TaZGF5S3wnSxT2OPItyzw97P3MJvlHJL0HSYLqJpeyPPdfcV6sw
   2mG/R3xv8N3iWnDNu9Xi2NebtDDtiPKHKnUbVZixtZWFyrvj7snfchPnK
   I=;
X-CSE-ConnectionGUID: 4URN8i6YQKWuFN1SdTCvqw==
X-CSE-MsgGUID: 2dFWsak7QjGuuX8+blHhnw==
Received: from unknown (HELO APZA006TMD.corpnet.asus) ([172.22.47.66])
  by ms.asus.com with ESMTP; 11 Dec 2026 16:27:57 +0800
Received: from mymail.asus.com (42.79.141.42) by APZA006TMD.corpnet.asus
 (172.22.47.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 16:27:55 +0800
From: Szuying Chen <Chloe_Chen@asmedia.com.tw>
To: <bot-gn@proton.me>
CC: <mika.westerberg@linux.intel.com>, <linux-usb@vger.kernel.org>,
	<westeri@kernel.org>, <andreas.noever@gmail.com>, <YehezkelShB@gmail.com>,
	<Richard_Hsu@asmedia.com.tw>, <Jesse1_Chang@asmedia.com.tw>,
	<Yd_Tseng@asmedia.com.tw>, <Chloe_Chen@asmedia.com.tw>
Subject: Re: thunderbolt: ASMedia ASM4242 nvm_active reads return data from offset/4
Date: Fri, 11 Dec 2026 16:27:27 +0800
Message-ID: <20261211082727.6650-1-Chloe_Chen@asmedia.com.tw>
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
X-TM-AS-Product-Ver: SMEX-14.0.0.3239-9.1.2019-30374.005
X-TM-AS-Result: No-10--12.852200-8.000000
X-TMASE-MatchedRID: QfHZjzml1E9xHKHpX0oMchhvdi92BBAur33ugClT3N6QEjOZZEyhAgQU
	ASklQjSv0geXv7apTLqMvETczUIRUbFlcEuzn4RcXuXnuSLRLfwtGfgFYDdbMFUhJdCkWz0LAR4
	MA8T0PDcqxI2/b/5IW2okkuYN6N41KGckYj4mnH8nJsdkk10vvBUk9SpeetB1KStxvEbqLE+qgC
	zIkuEtZ+cGXTUgfj/1Jwt4Eknxfs5QwND6z1kxqxqsS/8jaA/KXAnTnuWOS2bdQ3Ff71b2hjnxJ
	qun3snzhyRlPlpuvG5X3c1VEV2BJ+aOLqeqLSis7rDtsqRcYenJZ89OZhtOb8WjXSegCCAHh6X/
	ygrojSdFZ6er+YR20Q==
X-TM-AS-User-Approved-Sender: No
X-TM-AS-User-Blocked-Sender: No
X-TMASE-Result: 10--12.852200-8.000000
X-TMASE-Version: SMEX-14.0.0.3239-9.1.2019-30374.005
X-TM-SNTS-SMTP:
	C6F8D2432AC4375ADF82777022E5888CA92DB557DB1D1988050D9A049A26B73E2000:8

Hi Alex,

Thanks for the detailed note and for testing.

> One detail for whoever writes the patch: on this ASM4242 (DID 0x2428) the
> version and date also sit at different places once the read uses byte
> addressing. The current ASMEDIA_NVM_VERSION (0x28) and ASMEDIA_NVM_DATE
> (0x1c) only return the right values today because the dword offset
> (0x0a, 0x07) is treated as a byte offset. With byte addressing fixed,
> ASM4242 needs byte offsets 0x0a and 0x07 there.

You are right. Once the read path uses byte addressing, the version and date
need the real offsets (0x0a and 0x07) instead of the pre-multiplied 0x28
and 0x1c.

> One more question: does the ASM4242 also use byte addressing for
> NVM_SET_OFFSET (the NVM write path)? usb4_switch_nvm_set_offset() divides
> the address by 4 as well, so a firmware update from Linux could write to
> the wrong place. I have not tried any writes.

ASM4242 also uses byte addressing for NVM_SET_OFFSET. In the
current flow, the driver only sets the offset to 0, and the firmware
advances the write position internally. With offset 0, full-image
updates are unaffected. If a non-zero start offset is ever needed,
NVM_SET_OFFSET would need the same ASM4242-specific handling
(sw->config.device_id 0x2428 & 0x1428).

> I am happy to test a patch on this board (ASRock X870E Taichi, ASM4242,
> NVM 200011.250617, kernel 7.3).

Thanks again for offering to test.

Best regards,
Szuying

