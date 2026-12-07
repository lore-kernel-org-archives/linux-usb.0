Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607475;
	b=gCpk6yXaEykIEHJhRIapYvxeMzOY/m2DFmGbPmxPOgxsktSUO3XetR6e8pMAOCLKJrn6
	 GiZGrq/HrAyAbTSrdCpNwHrotlwMyqBK2+hEzQoYs7oIQ1vvT+gpe7hJVWXDsydOS8uiL
	 1VtcbFF/NcI0QSuDaYAiG8yYXRkMhg61OiYPMrb4DFgOaVXNuFT+D419OwIOe9rIUwUTw
	 tdeLtNroApQdbsnFDh+73KLYPMr9i0lRJ7wvBvZxZUU3D0p9lE/+1Cdd7LzuyZL+x0eNm
	 4XNPJ5CqAtS8ZddAbOKxCJpXHf6p18ii6uFVHKXrCE02hAGdqOBayrFQb+yGiBIbCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607475;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jTo1LhxGM9Yu/uftU6JDZzBVGXMsB9ddeY7q+2iVLwY=;
	b=U0beIAPtI7zUJ8sL86bHQ+G3BIbEfg8JzJe+4KP79izy/5TXI/mCLFJOzv8N2c22ZjvY
	 kdS0oa4zn9XyCMku5PBnslw33rdCwM1TqKYALw0JSDnA9DKgJHqBc4fx9uqZ+zJcu5/RD
	 IcxEPg6b7yDVJ0gO5kxKiH0xsJ69LEl1qigvBgiWzPrlfqmno4IfRMb4luCoga3egjGCj
	 X7X/Bs7gkp/DljZf7yHOnmaIoWpziPgWkAov4jDJCXQORE0EJYNu9ElvM6ntpVBEgHCfe
	 dR9aUcmw9NMLBiapN3yWaQ3g+QWk9RFiqDs3+TwoBj1f07lpo5yssU4MJ9E46EGeZOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD0B606A321
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 01:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD0B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: cd1559dcf1de11f19a56ed5b684f684d-20261207
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:08b9a47c-2473-49cf-8747-407ca4ff098d,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:e90a7470ef11ea06b99afb23e08259d7,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|865|898,TC:nil,Content:0|15|52|99,EDM
	:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cd1559dcf1de11f19a56ed5b684f684d-20261207
X-User: lijiayi@kylinos.cn
Received: from [172.25.120.32] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lijiayi@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1370223265; Mon, 07 Dec 2026 09:37:45 +0800
Message-ID: <7373b0e9-8d9a-4baf-88dc-48209fa54a82@kylinos.cn>
Date: Mon, 7 Dec 2026 09:37:41 +0800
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
To: Srinath Janakiraman <vjsrinath@live.com>,
 "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Cc: Mika Westerberg <westeri@kernel.org>,
 Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
From: Jiayi Li <lijiayi@kylinos.cn>
In-Reply-To: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Srinath,

在 2026/12/7 03:53, Srinath Janakiraman 写道:
>   - USB4 host router: ASMedia ASM4242 [1b21:2425] at 0000:76:00.0,
>     NVM 200011.250409, software connection manager
Sorry I didn't post the fix in my original thread. On our board, the
display issue after S3 resume went away once the ASM4242 USB4 host
router firmware was updated from NVM 200012.250409 to 200012.250811.

Since your board is running NVM 200011.250409, it might be worth
checking whether MSI has an ASM4242 firmware update for your model.

Best regards,
Jiayi
