Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695803;
	b=pXvw+9jOEa1WYmW3x1s8mPiKqYso1bB8SbwEDAYvoSJ3T/hL3PnrAInLGvrv7fRBqjU2
	 61G4UsuyDis0oXgDOGLcmPffKN8Fspxosc81zfXM1UZrSrrs7NpwXnn7PUz8VPDBJEACa
	 HDZU0JKhd4R5ArBUXQ0p68GhhzGKHJ0eIY1yIVXb7h1+hA7W+/zVtqpIL3N5uRiz7/AFZ
	 UENDgiLauljWma+WVpXKNga8S2/EK5CHA9ii8cJWhYwCRiYzuR6iZbDetbmQIPNXNSHX+
	 n1T1bkEO/AO/XP8lk4n8H5bVFjrCvkQgcZtWDTxfw5KUJ+7S8K9+BpICqpaapGbCR1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695803;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=I1OBI0XqqgKYjH6YsQ4PcEW5tBvOi02WKJzUk+q7EwE=;
	b=V0yGt11jhtw691EylwMOuOqqo5ur64LrNcsUQSv/v9DjOGAW64cbxcQa6XN0DFCTsVit
	 v/oG68e6QQYdxuC84+CQeZyIdh8Ir1X3o1lccamcssOjc/awTcj6AniJrAWo6MGi/S64W
	 hEHsXTTVawscWNPOQSzf30g6fn4Wl7f3AleZ1frl8D6UPfRHjXmjTxZtfbvTYRGLtoCs6
	 SvmGi809/eLSeeAEwOptEbJ1g17IcYEy2c3kbCN0zLltENM5jf+u1+dAF3k3vIL/gBik8
	 t+rvoyMm/pBhhiGGowBs96C54krjXmwr3onJEaN2ghoS+H3tDW3mdSW85o7zIa0RwYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3732A606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 02:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3732A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 76a5b2eef2ac11f19a56ed5b684f684d-20261208
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:8582ef06-648c-4fe1-aec1-a1c122809984,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:fc549b690d9b1a892ef7da2c4064f101,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|865|898,TC:nil,Content:0|15|52|99,
	EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
	A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 76a5b2eef2ac11f19a56ed5b684f684d-20261208
X-User: lijiayi@kylinos.cn
Received: from [172.25.120.32] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lijiayi@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1447346173; Tue, 08 Dec 2026 10:09:56 +0800
Message-ID: <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
Date: Tue, 8 Dec 2026 10:09:53 +0800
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
Subject: Re: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
To: =?UTF-8?Q?Achim_L=C3=B6bbert?= <aloebbert@gmx.de>,
 Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Srinath Janakiraman <vjsrinath@live.com>,
 "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 Mika Westerberg <westeri@kernel.org>,
 Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>,
 Mario Limonciello <superm1@kernel.org>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <7373b0e9-8d9a-4baf-88dc-48209fa54a82@kylinos.cn>
 <20261207064938.GJ953667@black.igk.intel.com> <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
From: Jiayi Li <lijiayi@kylinos.cn>
In-Reply-To: <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

在 2026/12/7 20:13, Achim Löbbert 写道:
> May I ask: how was the ASM4242 firmware update supplied in your case?
> - was it part of a BIOS update?
> - or was it part of a driver update? If so, for which component (chipset, USB,
> or anything else)?

I checked with the OEM. They got the ASM4242 firmware from their
distributor as a standalone image (NVM 200012.250811) and flashed it
directly using a hardware programmer.

Best regards,
Jiayi

